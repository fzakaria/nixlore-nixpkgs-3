From: "MarcoPolo" <MarcoPolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Sun, 11 Apr 2021 01:59:18 +0000
Message-ID: <63720.c817234167@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-817234167
X-GitHub-Login: MarcoPolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For getting usb only boot working I replaced the files in partition 1 with the versions from the [raspberry pi os image](https://www.raspberrypi.org/software/operating-systems/).  Not config.txt; and I didn't add any new files. I'm not sure what the difference is here, maybe some new change to support booting from USB? The original files booted the SD card fine, but failed when only the usb was present (no SD card).
