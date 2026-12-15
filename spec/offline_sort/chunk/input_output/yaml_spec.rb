# frozen_string_literal: true

require 'spec_helper'

describe OfflineSort::Chunk::InputOutput::Yaml do
  it_behaves_like "a valid chunk input output" do
    let(:chunk_class) { OfflineSort::Chunk::InputOutput::Yaml }
  end

  context "when the default external encoding is not UTF-8" do
    let(:tempfile) { Tempfile.open('chunk-input-output').tap(&:binmode) }
    let(:chunk_io) { described_class.new(tempfile) }
    let(:entries) { [['xŅ- injected'], ['café']] }

    around do |example|
      original_encoding = Encoding.default_external
      Encoding.default_external = Encoding::ISO_8859_1
      example.run
    ensure
      Encoding.default_external = original_encoding
    end

    it "reads entries back as UTF-8" do
      chunk_io.write_entries(entries)
      chunk_io.rewind

      expect(chunk_io.each.to_a).to eq(entries)
    end
  end
end
