From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-minimal-17.09 fails to boot from USB
Date: Sun, 01 Apr 2018 10:06:43 +0000
Message-ID: <38116.c377776289@nixpkgs.nixlore.dev>
In-Reply-To: <38116@nixpkgs.nixlore.dev>
References: <38116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38116#issuecomment-377776289
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the simple thing to try with the sticks is after the copying to unplug it, mount the ISO filesystem and run `sha256sum nix-store.squashfs`. I get `1b8ae9de66f02eda87e98967c7c01c85e11669f503a7fd7feef336120fe78593`.
