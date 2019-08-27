From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig-penultimate: disable by default
Date: Tue, 27 Aug 2019 00:05:29 +0000
Message-ID: <67529.c525080209@nixpkgs.nixlore.dev>
In-Reply-To: <67529@nixpkgs.nixlore.dev>
References: <67529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67529#issuecomment-525080209
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not too familiar with fonts in Linux, but I suspect we want either fontconfig-penultimate or fontconfig-ultimate enabled to get things working correctly. Some feedback from @ttuegel or anyone else who knows how fonts are supposed to work would be helpful. My understanding is that fontconfig-penultimate is probably a good thing to have, it's just gotten out of date in the few years since its last release. This is a little bit too close to a release for my liking, but I suppose we can always revert it in the release-19.09 branch if it causes issues.
