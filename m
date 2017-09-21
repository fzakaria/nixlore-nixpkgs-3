From: "cbarrett" <cbarrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Thu, 21 Sep 2017 18:01:58 +0000
Message-ID: <29628.c331235193@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#issuecomment-331235193
X-GitHub-Login: cbarrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @puffnfresh, nix-darwin user and self-appoitned guinea pig here. Your closure command doesn't seem to work for me. First, you probably have a spurious `xz` after the final pipe character. Second, your closure doesn't seem to have some signature nix-store is expecting: `error: imported archive of ‘/nix/store/bwax7l3946zn3l806727sd1fk8ssjgpv-glibc-2.25-49’ lacks a signature`
