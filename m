From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes if "Remember Password" is checked
Date: Fri, 23 Mar 2018 17:23:22 +0000
Message-ID: <34844.c375740280@nixpkgs.nixlore.dev>
In-Reply-To: <34844@nixpkgs.nixlore.dev>
References: <34844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34844#issuecomment-375740280
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a way to copy over the host's files. However, I'm working on nixos-unstable... Which has been stuck for 17 days! Since I see several steam-related commits coming from master, I'd like to wait until they reach unstable to actually commit my fix (and possibly unbreak nativeOnly... which gets marked as broken in 9c8137ca81fec5db81e0b9dc28055fa02548eeae). I'd like a better workflow, but I don't know any better :(

I have a working steam in unstable with this fix and the addition of vdpau and libva. I'd like @yegortimoshenko and @abbradar to chime in on what's the future of nativeOnly steam, since you both seem to be active around Steam on nixpkgs. Please page anyone more appropiate if I'm wrong :)

Is it worth the hassle having to fight Steam every time it breaks something? Or is it better to focus on linux-steam-integration, now that it's in nixpkgs? I'm also (very sloooooowly) working my way through making snapd available for NixOS, which would open up the possibility of using the linux-steam-integration snap and libraries, making Steam's weirdness someone else's problem entirely. I seem to need lots of help there though, getting it to just build was already a challenge, let alone work correctly...
