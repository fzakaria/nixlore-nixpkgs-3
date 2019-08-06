From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Tue, 06 Aug 2019 15:39:08 +0000
Message-ID: <65690.c518724987@nixpkgs.nixlore.dev>
In-Reply-To: <65690@nixpkgs.nixlore.dev>
References: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690#issuecomment-518724987
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs.pkgs = lib.mkOverride 0 pkgs;` don't work in my container configuration.

I get: `error: infinite recursion encountered, at /home/davidak/code/nixpkgs/lib/modules.nix:338:9`

@danbst any idea why this is?

log: https://gist.github.com/davidak/330d9baf772581408709ca8c53bca958
