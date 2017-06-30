From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document makeWrapper's --prefix
Date: Fri, 30 Jun 2017 20:47:47 +0000
Message-ID: <26999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26999
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://nixos.org/nixpkgs/manual/#ssec-stdenv-functions contains:

> prefixes the binary paths of `hello` and `git`'
> Be advised that paths often should be patched in directly
>  (via string replacements or in `configurePhase`).
> makeWrapper $out/bin/foo $wrapperfile --prefix PATH : ${lib.makeBinPath [ hello git ]}

This cannot be considered documentation in its current form, since one needs to look at the implementation or experiment to see what it's doing. I can guess what it does, and it's 99% right, but let's not go there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26999
