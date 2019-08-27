From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig-penultimate: disable by default
Date: Tue, 27 Aug 2019 01:25:05 +0000
Message-ID: <67529.c525095946@nixpkgs.nixlore.dev>
In-Reply-To: <67529@nixpkgs.nixlore.dev>
References: <67529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67529#issuecomment-525095946
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not too familiar with fonts in Linux, but I suspect we want either fontconfig-penultimate or fontconfig-ultimate enabled to get things working correctly. Some feedback from @ttuegel or anyone else who knows how fonts are supposed to work would be helpful. My understanding is that fontconfig-penultimate is probably a good thing to have, it's just gotten out of date in the few years since its last release. This is a little bit too close to a release for my liking, but I suppose we can always revert it in the release-19.09 branch if it causes issues.

Sure, I totally understand if it's cutting it close. My issue currently with `penultimate` is that it appears to be out of date, causing issues in Gnome3, and it's a default configuration that has to be maintained outside of nixpkgs.

It would be helpful if someone who's familiar with the current state of fontconfig offered some insights.
