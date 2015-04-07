From: "itcowed" <itcowed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-plugins: update youcompleteme to build with latest llvmPackages
Date: Tue, 07 Apr 2015 16:02:36 +0000
Message-ID: <7217.c90621611@nixpkgs.nixlore.dev>
In-Reply-To: <7217@nixpkgs.nixlore.dev>
References: <7217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7217#issuecomment-90621611
X-GitHub-Login: itcowed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok so with a fresh head today i looked at things again, i've rebased on master and still get the same error from travis. i found this travvis issue (https://github.com/travis-ci/travis-ci/issues/1972) which discusses g++ ooming the build due to template expansion. i'll try to build the files locally and see how much memory g++ is using, but it looks like we're not in a good place if that's the issue and maybe if others could be kind enough to confirm this builds for them we could merge it? as it were this was failing for me anyway and maybe that failure slipped through because ppl were already ignoring this build failure :P
