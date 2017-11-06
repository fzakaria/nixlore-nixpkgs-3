From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Mon, 06 Nov 2017 09:25:14 +0000
Message-ID: <27083.c342091267@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-342091267
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an annoying `emacsPackageOverrides` option, which is a no-op now and probably should be removed to avoid confusion. I've even fixed it initially, before learning about `overrideScope` in this thread.
