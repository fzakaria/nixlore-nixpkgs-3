From: "nkaretnikov" <nkaretnikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get ghcjs-ng building on macos
Date: Sun, 27 May 2018 01:26:39 +0000
Message-ID: <40788.c392298678@nixpkgs.nixlore.dev>
In-Reply-To: <40788@nixpkgs.nixlore.dev>
References: <40788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40788#issuecomment-392298678
X-GitHub-Login: nkaretnikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco, the patch works. But I get the same error with ghcjs710 and this one with ghcjs80:
```
% nix-shell --argstr compiler ghcjs80 --pure -j1                                                                                                  
error: attribute 'ghcjsHEAD' missing, at /nix/store/8wpyg9xqycb6xj5vlwadwnzxr8vgg1hx-nixpkgs/nixpkgs/pkgs/top-level/haskell-packages.nix:168:13
(use '--show-trace' to show detailed location information)
```
