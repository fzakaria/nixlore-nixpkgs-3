From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use non-official branding by default for Pale Moon
Date: Wed, 14 Mar 2018 18:58:34 +0000
Message-ID: <36917.c373137565@nixpkgs.nixlore.dev>
In-Reply-To: <36917@nixpkgs.nixlore.dev>
References: <36917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36917#issuecomment-373137565
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your reasons well, I just disagree with the means. Regarding OpenBSD, if you say that was a mistake then that's fine with me. The free and open source software community is already small and fragile without people hating and attacking each other.

Anyway non-technical matter aside, It's just that this is generally against the design of Nix and other distributions of maintaining a curated set of packages where each package should use the dependencies provided by the package manager to reduce disk space and compile time, allow easy patching, not mixing licenses, tracking dependencies etc.

Firefox, Chromium, other browsers and the vast majority of packages are doing this but there are exceptions, so I guess this could be one but I don't have a lot of experience and knowledge of Nix to say a definitive yes or no. I can surely say that I don't want the package removed because that would the possible worst solution for everybody, particularly for users that may see their browser of choice removed for reasons they couldn't care less.
