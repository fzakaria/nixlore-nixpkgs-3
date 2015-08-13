From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ZFS improvements
Date: Thu, 13 Aug 2015 07:19:37 +0000
Message-ID: <4807.c130562826@nixpkgs.nixlore.dev>
In-Reply-To: <4807@nixpkgs.nixlore.dev>
References: <4807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4807#issuecomment-130562826
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was told to leave a comment here. Not sure why I'm not opening a new issue, but whatever.

The docs for `networking.hostId` are confusing. They say it should be a unique number, but it doesn't exactly state why. It's apparently used by ZFS for now, but I had to find that out by asking on IRC. It should state that if you aren't using ZFS or whatever uses it, you can safely remove it. Especially since it's a part of the `nix-generate-config` generated configuration.
