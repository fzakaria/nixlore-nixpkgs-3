From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy built against buggy OpenBLAS in 18.09 - should we follow numpy builds?
Date: Thu, 15 Nov 2018 15:47:18 +0000
Message-ID: <50407.c439086601@nixpkgs.nixlore.dev>
In-Reply-To: <50407@nixpkgs.nixlore.dev>
References: <50407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50407#issuecomment-439086601
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some scientific user should just setup some tests and based on those tests some set of candidate combinations of versions would be computed. Finally, a simple heuristic to compute a combination of versions compatible with all should be computed and outputted. That's the version that should end up in a release or in `master` generally. 

This procedure should be run every day in some CI system. 

Depending on others for such stuff is manual work and will never work in the long term. 

In scientific communities, it's unfortunately the case that newer versions don't always mean "better" versions. There are some other software ecosystems for which a similar thing holds.
