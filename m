From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Thu, 05 Apr 2018 11:56:11 +0000
Message-ID: <37401.c378911225@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-378911225
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting rid of `isArm` conflicts with other distros because as mentioned, they call it 'ARM' as well and no one calls it AArch32. As was mentioned, Fedora has `%ifarch %{arm}`, Buildroot has `BR2_arm` and Gentoo has `KEYWORDS=arm`. If `isArm` confuses people, too bad but that's the name used by essentially all the distros.
