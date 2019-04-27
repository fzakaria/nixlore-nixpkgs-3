From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bind update (9.12.4-P1) build failure on aarch64
Date: Sat, 27 Apr 2019 15:28:30 +0000
Message-ID: <60301.c487295209@nixpkgs.nixlore.dev>
In-Reply-To: <60301@nixpkgs.nixlore.dev>
References: <60301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60301#issuecomment-487295209
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be fine with picking https://gitlab.isc.org/isc-projects/bind9/commit/d72f436b7d7c697b262968c48c2d7643069ab17f.diff for the 9.12 based bind packages..

Upstream added that commit right after the release.

The package did build successfully. I am running the bind VM test right now. If everything goes well - and we do not decide against this patch - I'll reply to the oss-sec thread with our workaround/solution.
