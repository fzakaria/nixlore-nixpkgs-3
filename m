From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] potrace: 1.15 -> 1.16
Date: Fri, 11 Oct 2019 09:44:23 +0000
Message-ID: <69748.r300577386@nixpkgs.nixlore.dev>
In-Reply-To: <69748@nixpkgs.nixlore.dev>
References: <69748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69748#pullrequestreview-300577386
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can build most direct reverse-deps successfully:

Result of `nix-review pr 69748` [1](https://github.com/Mic92/nix-review)

  5 package were build:
- emojione (asciidoc-full ,digikam5 ,enblend-enfuse ,python27Packages.rivet ,sagemath)
  - inkscape (asciidoc-full ,digikam5 ,enblend-enfuse ,python27Packages.rivet ,sagemath)
  - potrace (asciidoc-full ,digikam5 ,enblend-enfuse ,python27Packages.rivet ,sagemath)
  - texlive.combined.scheme-minimal (asciidoc-full ,digikam5 ,enblend-enfuse ,python27Packages.rivet ,sagemath)
  - twemoji-color-font (asciidoc-full ,digikam5 ,enblend-enfuse ,python27Packages.rivet ,sagemath)

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
