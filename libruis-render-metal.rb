class LibruisRenderMetal < Formula
  desc "Metal renderer for the ruis GUI library."
  homepage "https://github.com/cppfw/ruis-render-metal"
  url "https://github.com/cppfw/ruis-render-metal/archive/1.0.4.tar.gz"
  sha256 "1f3aaa7058cc3e51a67bcd758e094388f6b79880abd95b3f84368c80bf4de9ba"

  depends_on "prorab" => :build
  depends_on "prorab-extra" => :build
  depends_on "libruis"
  depends_on "libutki"
  depends_on "librasterimage"
  depends_on "libr4"

  # use gmake here because otherwise homebrew uses default Mac's make which is of too old version 3.81
  def install
    ENV['PATH'] += ":#{ENV['HOMEBREW_PREFIX']}/bin"
    system "#{ENV['HOMEBREW_PREFIX']}/opt/make/libexec/gnubin/make", "--include-dir=#{ENV['HOMEBREW_PREFIX']}/include", "install", "PREFIX=#{prefix}", "lint=off"
  end

  test do
    system "#{ENV['HOMEBREW_PREFIX']}/opt/make/libexec/gnubin/make", "--include-dir=#{ENV['HOMEBREW_PREFIX']}/include", "test"
  end
end
