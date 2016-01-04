From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsencrypt: 0.1.0 -> 0.1.1-corrected
Date: Mon, 04 Jan 2016 03:04:47 +0000
Message-ID: <12123.c168570076@nixpkgs.nixlore.dev>
In-Reply-To: <12123@nixpkgs.nixlore.dev>
References: <12123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12123#issuecomment-168570076
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `-corrected` is really the tag they use for the release - apparently the first v0.1.1 release tag was broken and had to be redone.  Maybe we can keep the package as 0.1.1 and just use the v0.1.1-corrected tag to fetch the source.

I'll just patch le_util.py as you suggest - that does sound like a better idea than using sw_vers.
