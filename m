From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.4 -> 2.4.0
Date: Thu, 11 Apr 2019 15:26:44 +0000
Message-ID: <58242.c482161757@nixpkgs.nixlore.dev>
In-Reply-To: <58242@nixpkgs.nixlore.dev>
References: <58242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58242#issuecomment-482161757
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and tried this out on Arch Linux and everything seems to be working fine. I compared it with the official Arch Linux build and the only difference I noticed is that the official build includes some extra plugins (since it uses `WITH_XC_ALL`).

Unfortunately I don't have a macOS machine to test this on, but I did notice a macOS specific option that was added about a year ago: `WITH_XC_TOUCHID` (https://github.com/keepassxreboot/keepassxc/commit/d9fcdd29202d0850961e25bb1acd2acaff5ed90d). Should this be considered for the macOS build?
