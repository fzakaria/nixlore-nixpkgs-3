From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suitesparse build failed on hydra (transiently)
Date: Mon, 31 Dec 2018 17:19:19 +0000
Message-ID: <52709.c450670917@nixpkgs.nixlore.dev>
In-Reply-To: <52709@nixpkgs.nixlore.dev>
References: <52709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52709#issuecomment-450670917
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: https://logs.nix.samueldr.com/nixos-dev/2018-12-31#1835680;

Summary:
- failure is not reproducible on that machine
- plenty of ram

I'm upgrading suitesparse in #53128, maybe we get lucky.
