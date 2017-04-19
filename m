From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Wed, 19 Apr 2017 04:43:26 +0000
Message-ID: <24964.c295086004@nixpkgs.nixlore.dev>
In-Reply-To: <24964@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#issuecomment-295086004
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out I actually broke the old `make-disk-image.nix` in my last `nixos-prepare-root` PR. I'd rather not put effort into fixing it if we're going to replace it with this in the next day or two. Does anyone expect this PR to be particularly contentious?
