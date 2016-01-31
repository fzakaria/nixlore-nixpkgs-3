From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmware-linux-nonfree: update to master
Date: Sun, 31 Jan 2016 13:21:44 +0000
Message-ID: <12696.c177499475@nixpkgs.nixlore.dev>
In-Reply-To: <12696@nixpkgs.nixlore.dev>
References: <12696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12696#issuecomment-177499475
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, interesting! I'm gonna bump this to the current state of https://github.com/wkennington/linux-firmware/commits/2016-01-26 because there are new versions for my iwlwifi card. Depending on the kernel version sometimes missing firmware revisions cause the kernel to initialize the card only up to one minute after boot which causes the wpa_supplicant service to fail on boot.
