From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Fri, 06 Apr 2018 10:53:53 +0000
Message-ID: <37401.c379219227@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-379219227
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No I don't like `is32BitArm` because again, Fedora doesn't call it `%ifarch %{32bitarm}`, Buildroot doesn't call it `BR2_32bitarm` and Gentoo doesn't call it `KEYWORDS=32bitarm` or whatever. If back during AArch64 launch time someone had successfully convinced the rest of the distros to call it had, then yes there'd be a point. But no one did, and the cat has been out of the bag for years. The de facto name used by distros and other parts of the open source community is 'arm'. Inventing some new name would be a new instance of https://xkcd.com/927/.
