From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Wed, 22 Jun 2016 18:48:35 +0000
Message-ID: <16391.c227840731@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-227840731
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. We could in theory extract individual packages from that with texlive.tlpdb as that contains file lists... 

But anyway, I don't see what we could get. I don't think there's a way to fetch efficiently individual files at individual revisions from svn (http to to web frontend might be the best shot) and it's likely without a mirror as well. And, from later #10026 discussion it's apparently not a problem for us to mirror snapshots of all the compressed packages (and e.g. update them yearly)... maybe not for docs as that's ~1.3 GB but the rest is 0.7 GB.
