From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: File System / SSD Failures on Lenovo X250 (not kernel, not hardware)
Date: Tue, 08 Dec 2015 18:47:43 +0000
Message-ID: <11276.c162977509@nixpkgs.nixlore.dev>
In-Reply-To: <11276@nixpkgs.nixlore.dev>
References: <11276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11276#issuecomment-162977509
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dhess can you try the latest unstable channel? I'm running 4.2.6 on the (Intel Atom) Supermicro and it's been stable for 30 hours.

@aaronlevin the option is typically called "disable AHCI" or something like that. Since you upgraded the firmware, what does `dmidecode | grep -A1 'Vendor: LENOVO' | tail -n 1` produce?
