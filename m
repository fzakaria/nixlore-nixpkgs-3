From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/refind: init
Date: Tue, 15 Oct 2019 12:13:20 +0000
Message-ID: <58121.c542181499@nixpkgs.nixlore.dev>
In-Reply-To: <58121@nixpkgs.nixlore.dev>
References: <58121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58121#issuecomment-542181499
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for not reporting back.
my notebook had an unfortunate encounter with a full cup of black-gold ...
followed by a lot happening in my personal life.

@lheckemann as far as i remember the problems i encounter where something along these lines:
- the initial nixos installation (by `nixos/tests/installer.nix`) seems to be run in bios-mode even tho `isEfi` is set
- refind seems to have a problem installing in that mode (systemd-boot does not)
-> refind will start on restart of test-vm after initial installation but will not find its configuration

that's where i got stuck and then i couldnt work on it any further.
i will try to pick this up as soon as i find the time.

sorry for the delays.
