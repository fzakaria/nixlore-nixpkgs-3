From: "elaOnMars" <elaOnMars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon graphics ring stalled issue
Date: Sat, 19 May 2018 10:36:38 +0000
Message-ID: <39573.c390396155@nixpkgs.nixlore.dev>
In-Reply-To: <39573@nixpkgs.nixlore.dev>
References: <39573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39573#issuecomment-390396155
X-GitHub-Login: elaOnMars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vcuncat: It seems that installing xf86-video-amdgpu has maybe fixed this issue...
I'll monitor it because "ringing" occured late and only after a couple of reboots.

I've edited my text above regarding the idea to add 
 radeon.dpm=1 to the kernelParams which had produced a black screen.
