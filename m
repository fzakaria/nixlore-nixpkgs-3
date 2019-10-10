From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: 0.2.18 -> 0.2.19
Date: Thu, 10 Oct 2019 02:00:47 +0000
Message-ID: <70697.c540292804@nixpkgs.nixlore.dev>
In-Reply-To: <70697@nixpkgs.nixlore.dev>
References: <70697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70697#issuecomment-540292804
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing
>spotifyd --version outputs spotifyd 0.2.18. As far as I can tell upstream forgot to bump the version before release.

yeah, it seems like the version is behind of the released tag https://github.com/Spotifyd/spotifyd/compare/v0.2.18...v0.2.19
>Did you check that the spotifyd service module still works as expected?

yes, it seem to work
>Perhaps add yourself as maintainer for the spotifyd service module as well (if you do use it)?

I don't use the module (yet)
