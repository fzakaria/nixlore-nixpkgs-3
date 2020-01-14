From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of Zen-kernel
Date: Tue, 14 Jan 2020 06:08:25 +0000
Message-ID: <74834.c574018776@nixpkgs.nixlore.dev>
In-Reply-To: <74834@nixpkgs.nixlore.dev>
References: <74834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74834#issuecomment-574018776
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would hope that for packaging a new kernel, the main effort is building/testing, indeed — the bcachefs example confirms this (it just passes another source, additional config and some meta like resetting maintainers)

@Fuzen-py If you get around to try doing this, feel free to ping me for Nix-level review/merge once you have test the kernel and find it working fine.
