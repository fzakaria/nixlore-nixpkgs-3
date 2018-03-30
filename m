From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-minimal-17.09 fails to boot from USB
Date: Fri, 30 Mar 2018 14:57:52 +0000
Message-ID: <38116.c377542418@nixpkgs.nixlore.dev>
In-Reply-To: <38116@nixpkgs.nixlore.dev>
References: <38116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38116#issuecomment-377542418
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce. I downloaded the same iso from the website (with sha256sum `83b052831d82b421cf6bc6e639df0a8b4f7a7de5e7b2dd5d036711faa058af3b`), booted in QEMU with `qemu-system-x86_64 -boot d -cdrom nixos-minimal-17.09.3205.12512f25e9e-i686-linux.iso -m 512` and it boots normally all the way.
