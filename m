From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix CVE-2014-0475 by upstream patches
Date: Mon, 04 Aug 2014 14:49:11 +0000
Message-ID: <3445.c51069844@nixpkgs.nixlore.dev>
In-Reply-To: <3445@nixpkgs.nixlore.dev>
References: <3445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3445#issuecomment-51069844
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The errors in `staging` look like they were caused by a system malfunction rather than like genuine build errors. I'll push this patch to that branch, then we'll have lots or re-builds, and this is probably going to fix most of the issues we're seeing now.
