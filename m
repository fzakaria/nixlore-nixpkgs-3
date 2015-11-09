From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: biber isn't packaged in texlive (-new)
Date: Mon, 09 Nov 2015 18:49:48 +0000
Message-ID: <10926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10926
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running
`nix-shell -p 'texlive.combine {inherit (texlive) biber scheme-small; }' --pure`
the `biber` executable cannot be found.

I'm using `nixpkgs-16.03pre71332.f490186`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10926
