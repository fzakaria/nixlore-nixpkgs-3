From: "BenBals" <BenBals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev rules to support U2F security keys
Date: Sat, 29 Dec 2018 16:04:21 +0000
Message-ID: <53036.c450502540@nixpkgs.nixlore.dev>
In-Reply-To: <53036@nixpkgs.nixlore.dev>
References: <53036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53036#issuecomment-450502540
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right! I have gotten my YubiKey for Christmas and spent the last few days trying to set it up. I only figured it out today.

While the other package offers the functionality, I have not been able to find it. I have looked at it now and its description is focused on the C library in whose repo the rules happen to live.

So I suggest we have to separate packages dealing with the different responsibilities or we ought to improve the visibility of the other one for users like me who want to use a security key, not write applications supporting it.

I have made a point in including all supported keys in the long description of the package, so that any search for either one of them will bring up the package. I also believe the name `u2f-udev-rules` describes what the package does really well and it should be easy to search for.

Either solution would be fine for me, but improving the ease of setup for these devices on nixos is something that matters in my opinion.
