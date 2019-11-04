From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Mon, 04 Nov 2019 22:28:03 +0000
Message-ID: <72401.c549576591@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-549576591
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @kirelagin I haven't looked at this stuff yet, but it's sounds promising!

Me and @flokli have been eyeing taking a stab at this for quite some time already. We did some preliminaries recently, like getting systemd built with `cryptsetup` support (https://github.com/NixOS/nixpkgs/pull/66856).

We hang around a lot on #nixos-systemd in freenode. Please feel free to join that channel. It's populated by people who usually do systemd maintenance work for NixOS. I'm pretty sure everybody there is very willing to collaborate and brainstorm on this!
