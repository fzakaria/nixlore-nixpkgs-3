From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberry pi doesn't boot without monitor attached
Date: Tue, 02 Jun 2026 05:57:33 +0000
Message-ID: <70230.c4599122414@nixpkgs.nixlore.dev>
In-Reply-To: <70230@nixpkgs.nixlore.dev>
References: <70230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70230#issuecomment-4599122414
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> people should have access to the resolution.
> I can verify this issue on the raspi 5 and manually adding the line `hdmi_force_hotplug=1` to `/boot/firmware/config.txt` still works. (The file location was moved inside the OS.)

Should that make it into https://github.com/NixOS/nixos-hardware/tree/master/raspberry-pi?

Where does that config live? Is it `boot.kernelParams` or something different?
