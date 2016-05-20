From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Epub format for manual
Date: Fri, 20 May 2016 11:51:34 +0000
Message-ID: <15575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15575
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@silverhook:

I really like the fact that the NixOS manual is easy to find and browse and it's very nicely written as well.

What would make the manual even more usable for me would be if there was a usable downloadable file, so I can read it offline comfortably on an e-ink ebook reader.

Therefore I would propose that the NixOS manual (and Nix etc.) should be uploaded in ePUB and PDF format.

PDF is a very good format for documents that you want to send to someone to print and make sure their output is (pretty much) the same as yours. But they don't reflow the text and reading an A4 PDF on a A5 ebook reader is a bit of a pain. So we need a PDF version for printing and something else for reading on different screens.

EPUB is a (flexible and) reflowing open format and intended to be read in browsers, different screens and ebook readers.

It shouldn't be too much of an effort to export to, since ePUB is by definition just HTML, CSS, JavaScript and metadata put into a ZIP.

Ported from https://github.com/NixOS/nixos/issues/237

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15575
