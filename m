From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixOS: keyboard not working after boot
Date: Sun, 30 Aug 2015 12:26:57 +0000
Message-ID: <6132.c136132142@nixpkgs.nixlore.dev>
In-Reply-To: <6132@nixpkgs.nixlore.dev>
References: <6132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6132#issuecomment-136132142
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nigelgbanks I downloaded unstable: https://nixos.org/releases/nixos/unstable/nixos-16.03pre67851.0392197/

Keyboard works and it's now as simple as `dd if=/tmp/nixos-minimal-16.03pre67851.0392197-x86_64-linux.iso of=/dev/sdb bs=10M` to make the USB!
