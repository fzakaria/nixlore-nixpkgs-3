From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde4: added the security patch for CVE-2014-5033 to nixpkgs because it is not available upstream
Date: Wed, 10 Sep 2014 07:59:58 +0000
Message-ID: <4010.c55082865@nixpkgs.nixlore.dev>
In-Reply-To: <4010@nixpkgs.nixlore.dev>
References: <4010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4010#issuecomment-55082865
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: this is not me adding a new security patch, only adding to the repository the patch that is not available at the previous url. I got it from an archlinux repository (https://raw.githubusercontent.com/archlinuxarm/PKGBUILDs/a1fc3316a0b1234028fe448c95f5d0e7643a405e/extra/kdelibs/kdelibs-cve-2014-5033.patch), and I though it would be better to put it directly in nixpkgs rather than adding an indirect link to another distro's repository.
