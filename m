From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Mon, 24 Feb 2020 14:57:39 +0000
Message-ID: <76420.c590362305@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-590362305
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no problem @tgunnoe ! You can also use makeLibraryPath to set LD_LIBRARY_PATH.

e.g.
```nix
LD_LIBRARY_PATH = lib.makeLibraryPath [ pkgs.zlib pkgs.libX11 ];
```
