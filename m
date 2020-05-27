From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Wed, 27 May 2020 01:18:56 +0000
Message-ID: <71554.c634366786@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-634366786
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The superuser permissions are only needed to give the vr launcher executable thingy the capability to set a nice below 0 for better performance. This is optional of course and has nothing to do with the actual issue.

A few things you might want to do:

1. Restart Steam/SteamVR, Reboot and re-plug. Yes, I know it's obvious but you wouldn't believe how often this has fixed my VR setup. I had the same error seen in OP's second screenshot yesterday and fixed it by restarting Steam and SteamVR.
2. Make sure it actually works on Windows, SteamOS and/or Ubuntu; this might not be a NixOS problem.
3. Try different ports for HDMI and USB
4. Try a different DE/windowManager

I'm on unstable with i3 and works just fine on my Vive\* after a bit of twiddling but getting VR to work properly is a bit of a process anyways.

\* Well, about as fine as it can work on Linux currently. No power management or motion smoothing and bad stuttering on Nvidia :(
