From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SteamVR fails to load into games
Date: Wed, 27 May 2020 06:43:05 +0000
Message-ID: <71554.c634462102@nixpkgs.nixlore.dev>
In-Reply-To: <71554@nixpkgs.nixlore.dev>
References: <71554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71554#issuecomment-634462102
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> The superuser permissions are only needed to give the vr launcher executable thingy the capability to set a nice below 0 for better performance. This is optional of course and has nothing to do with the actual issue.

It is also required to enable async reprojection last time I checked, which is very important feature for having a stable framerate submitted to the HMD.
