From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update boehm-gc to 7.6
Date: Thu, 01 Dec 2016 21:52:53 +0000
Message-ID: <20753.c264306985@nixpkgs.nixlore.dev>
In-Reply-To: <20753@nixpkgs.nixlore.dev>
References: <20753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20753#issuecomment-264306985
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gets found when `pkgconfig` is added: https://github.com/dezgeg/nixpkgs/commit/6d786fe7259ce25ddccfc8ea62430534c5dd4f51
I checked the cygwin patch and at appears to be already applied in the 7.6 branch.

However, what's currently confusing me (if I'm looking at it right) is that the latest 7.6.x release doesn't appear to have a fix for this CVE: https://github.com/ivmai/bdwgc/issues/135
