From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.4.0 -> 2.4.1
Date: Sat, 28 Sep 2019 01:03:52 +0000
Message-ID: <69731.c536137460@nixpkgs.nixlore.dev>
In-Reply-To: <69731@nixpkgs.nixlore.dev>
References: <69731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69731#issuecomment-536137460
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build buildbot buildbot-full buildbot-ui
@GrahamcOfBorg build python3Packages.buildbot-worker python2Packages.buildbot-worker
The test usually fails on ofborg, but works fine on Hydra and locally.
@GrahamcOfBorg test buildbot
