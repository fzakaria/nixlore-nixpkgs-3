From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Thu, 21 Nov 2019 22:14:19 +0000
Message-ID: <49734.c557296790@nixpkgs.nixlore.dev>
In-Reply-To: <49734@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#issuecomment-557296790
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any updates on this pull request, please?

@mmahut I'm no longer using NixOS in the particular thinkpad where `dockd` was relevant (using it along i3wm). 

Also the upstream `dockd` project it no very well maintained, that's why it kind of discouraged me to keep working on this PR and _officially_ include a package that would turn abandon-ware very quickly. 

Still, I can put the work on a additional overlay to be  included by those who don't  really care about _anything_ and just enjoy the pleasures of automatically adjust into the additional monitors when is docked. With enough :clap:s and :tada:s I can make it happen.

@roberth would it be better if I just close this PR? To at least make it `-1` in the number of open PRs?
