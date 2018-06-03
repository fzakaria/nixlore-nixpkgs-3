From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of bootstrap-stage0-binutils-wrapper, required for more or less every other package, fails due to failure to chmod things
Date: Sun, 03 Jun 2018 00:11:42 +0000
Message-ID: <41341.c394125724@nixpkgs.nixlore.dev>
In-Reply-To: <41341@nixpkgs.nixlore.dev>
References: <41341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41341#issuecomment-394125724
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of this sticky bit business, you need to set up Nix in multi-user mode for these sort of things to work: https://nixos.org/nix/manual/#ssec-multi-user
