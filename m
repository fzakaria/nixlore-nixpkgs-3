From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Fri, 05 Aug 2016 20:11:06 +0000
Message-ID: <16391.c237950763@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-237950763
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, more testing. Also, repo size would grow significantly (by almost 2 MB), thanks to upstream migrating to much longer hashes, but I suppose we don't have a nice solution for such problems yet. And there surely are some other minor details, most of which don't need to delay merging.
