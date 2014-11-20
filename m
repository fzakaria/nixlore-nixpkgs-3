From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh fails because anonscm.debian.org is down
Date: Thu, 20 Nov 2014 10:44:57 +0000
Message-ID: <5055.c63790527@nixpkgs.nixlore.dev>
In-Reply-To: <5055@nixpkgs.nixlore.dev>
References: <5055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5055#issuecomment-63790527
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can download it OK now (standard nix-build).

It's a long-standing question whether to copy patches into nixpkgs tree or have them downloaded. There's the nixos hashed mirror, but I'm not sure what things exactly are put in there.
