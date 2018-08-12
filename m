From: "twashing" <twashing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-minimal-17.09 fails to boot from USB
Date: Sun, 12 Aug 2018 03:20:51 +0000
Message-ID: <38116.c412315766@nixpkgs.nixlore.dev>
In-Reply-To: <38116@nixpkgs.nixlore.dev>
References: <38116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38116#issuecomment-412315766
X-GitHub-Login: twashing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@clayt0nk Hmm, interesting. My USB still fails, when calling `sync` after writing with `dd`. I also tried re-formatting the USB stick with `fdisk`, to just have 1 bootable partition. No dice. 

Thanks for the feedback. I created an [SO question](https://unix.stackexchange.com/questions/462078/bootable-nixos-isos-not-working-18-03-132847), as there seems to be something particularly quirky about my setup. Dunno.
