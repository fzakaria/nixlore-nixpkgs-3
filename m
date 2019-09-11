From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/azure: revamp, make it easy to do ongoing maintenance
Date: Wed, 11 Sep 2019 11:23:49 +0000
Message-ID: <62635.c530337759@nixpkgs.nixlore.dev>
In-Reply-To: <62635@nixpkgs.nixlore.dev>
References: <62635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62635#issuecomment-530337759
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@idontgetoutmuch My `azure` branch currently has instructions that will let you build and boot a custom image, along with a script to build a "SIG Image" which can then be automatically replicated to new regions, etc. When I finish testing and writing the docs for the "release" process, I will clean up this PR and we can get a new proper image released. I just pushed a new commit that is mostly-ish tested.

Hopefully as a follow up, we can remove all of the old images. I really don't think there's any point in keeping them around.
