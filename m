From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.MASS: download error
Date: Tue, 24 Nov 2015 09:17:19 +0000
Message-ID: <11230.c159204040@nixpkgs.nixlore.dev>
In-Reply-To: <11230@nixpkgs.nixlore.dev>
References: <11230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11230#issuecomment-159204040
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've enabled Hydra builds for R in the `release-15.09` branch in 6c9911ddee66a52fc078bb3ed550c2676c43e86d. Hopefully, that will make those source tarballs available in our cache and mitigate those kind of problems in the future.
