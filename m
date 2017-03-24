From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_ppsspp:_1.1.0_=E2=86=92_1.3?=
Date: Fri, 24 Mar 2017 04:10:29 +0000
Message-ID: <23970.c288928733@nixpkgs.nixlore.dev>
In-Reply-To: <23970@nixpkgs.nixlore.dev>
References: <23970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23970#issuecomment-288928733
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both of those build issues may be caused by the switch to fetchFromGitHub, if you did that in your version, because it would then have failed to include the required submodules.

I've been running this version on NixOS 16.09 for some time, so I know it works there. I've made the recommended changes and I'm rebuilding on my system now to verify that it builds on this branch as well and not just the stable channel.

I'll force push and resubmit for your review once I can verify that the build works. No worries on clobbering it; thankfully Git is good. Thanks for your time and oversight. :-)
