From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: naming and configuration of packages
Date: Tue, 14 Nov 2017 22:02:56 +0000
Message-ID: <31599.c344414146@nixpkgs.nixlore.dev>
In-Reply-To: <31599@nixpkgs.nixlore.dev>
References: <31599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31599#issuecomment-344414146
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think that the build flag is kind of cryptic but it looks like the terminology is coming from the wine project itself (

Instead of having an arch flag with 3 values and rather arbitrary names one could have two binary flags (e.g. arch32 and arch64). If both are true it is the WoW version that needs to be built. Alternatively, there could be a parameter taking the set of supported architectures.

My 2c is that “version” should be used for versions e.g. 1.29.01 and not for moving targets such as stable etc.

I’ll look into how the configuration is done.
