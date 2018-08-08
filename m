From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: name collision in input Nix expressions, skipping ~/.nix-defexpr/channels_root/nixpkgs'
Date: Wed, 08 Aug 2018 16:04:38 +0000
Message-ID: <44721.c411460397@nixpkgs.nixlore.dev>
In-Reply-To: <44721@nixpkgs.nixlore.dev>
References: <44721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44721#issuecomment-411460397
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I deleted .nix-defexpr and ran nix-env --update and got the folder back and I can now run nix-env -u but still do not get the most recent versions e.g. still clang 5 and not 7. Do the unstable packages have a certain prefix or anything?

the docs say https://nixos.org/nixpkgs/download.html
> After this, you can use nix-env to install available packages.
