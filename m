From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add StartLimitIntervalSec to unit config
Date: Tue, 08 Jan 2019 03:16:11 +0000
Message-ID: <50849.c452161020@nixpkgs.nixlore.dev>
In-Reply-To: <50849@nixpkgs.nixlore.dev>
References: <50849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50849#issuecomment-452161020
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil can you elaborate? I see two references to `StartLimitIntervalSec` in the repo, but do those actually work? I don't have access to my test box right now. I thought all the unit configuration options needed to be enumerated in `nixos/modules/system/boot/systemd-unit-options.nix` for them to be usable.

This commit also adds the documentation in line with all the other unit configuration options.
