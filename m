From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msr-tools: nixos module to avoid CPU throttling
Date: Tue, 26 Sep 2017 08:12:25 +0000
Message-ID: <29764.c332121088@nixpkgs.nixlore.dev>
In-Reply-To: <29764@nixpkgs.nixlore.dev>
References: <29764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29764#issuecomment-332121088
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardware repo is really for "recommended settings for particular pieces of hardware" which probably makes that repo equally unsuitable for this PR...

We can today configure many aspects of the various pieces hardware supported by NixOS - I think this PR is just one aspect of that. 

The questions as I see them:

1) does this type of PR belong in the main repo?
 a) if not, is it then nixos-hardware?
 b) if not nixos-hardware, where then?
2) assuming it does belong, are the warnings sufficiently strongly worded?
3) I did contemplate putting in a remark about running with this option enabled for ~6 months on a machine dedicated to kodi without any problems, but just because it hasn't gone up in smoke doesn't mean it won't.
