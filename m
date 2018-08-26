From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-generate-config` multi-device file systems: only one luks device entry generated
Date: Sun, 26 Aug 2018 13:11:08 +0000
Message-ID: <44917.c416037984@nixpkgs.nixlore.dev>
In-Reply-To: <44917@nixpkgs.nixlore.dev>
References: <44917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44917#issuecomment-416037984
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same occurs here though sda2 is a swap partition in my case while sda3 is a btrfs partition. Creates a `luks.devices` for the btrfs partition only.
