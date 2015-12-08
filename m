From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Tue, 08 Dec 2015 19:16:24 +0000
Message-ID: <11276.c162986493@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-162986493
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronlevin I believe you're on a Lenovo laptop, whereas I'm on a Supermicro server, so the BIOSs will obviously be quite different; but in my case, the option was located in the "SATA settings" page. For the SATA mode, my BIOS gives a choice of AHCI, RAID, or IDE. I set mine to IDE (default and highest-performance mode is AHCI).

@mbakke I'd prefer to stay on the latest release channel as I want to use this machine to deploy other release-channel hosts using Nixops.

Do you know whether it's possible to run Nixops on the unstable NixOS channel to deploy NixOS hosts on a different (stable) channel? I searched a bit for info about that and concluded that it isn't supported.
