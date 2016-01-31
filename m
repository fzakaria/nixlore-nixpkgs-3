From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmware-linux-nonfree: update to master
Date: Sun, 31 Jan 2016 19:16:13 +0000
Message-ID: <12696.c177590982@nixpkgs.nixlore.dev>
In-Reply-To: <12696@nixpkgs.nixlore.dev>
References: <12696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12696#issuecomment-177590982
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you want to use the dated branches as they are a merge of iwlwifi and
linux-firmware periodically.
On Sun, Jan 31, 2016 at 5:21 AM Franz Pletz notifications@github.com
wrote:

> Oh, interesting! I'm gonna bump this to the current state of
> https://github.com/wkennington/linux-firmware/commits/2016-01-26 because
> there are new versions for my iwlwifi card that depending on the kernel
> version sometimes causes the kernel to initialize the card up to one minute
> after boot which causes the wpa_supplicant service to fail on boot.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/12696#issuecomment-177499475.
