From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grsecurity: discontinue support
Date: Fri, 28 Apr 2017 19:07:07 +0000
Message-ID: <25277.c298081969@nixpkgs.nixlore.dev>
In-Reply-To: <25277@nixpkgs.nixlore.dev>
References: <25277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25277#issuecomment-298081969
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm strongly in favor of just deleting everything, TBH. Supporting dead code for use-cases barely anyone will have (not just using NixOS but also paying a grsec license) only has negative effects, IMO.

I agree with Micay from the Arch list: there are no good answers here and nothing is comparable. It's best to just drop it now, since it's going to be nothing but dead weight in the future.
