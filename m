From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive-bin: fix build by using updated poppler patch
Date: Tue, 08 May 2018 16:23:56 +0000
Message-ID: <40180.c387460491@nixpkgs.nixlore.dev>
In-Reply-To: <40180@nixpkgs.nixlore.dev>
References: <40180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40180#issuecomment-387460491
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using newer version of patch we were already using, FWIW.

We may wish to grab something like [this combined patch from LFS](http://www.linuxfromscratch.org/patches/blfs/svn/texlive-20180414-source-upstream_fixes-1.patch) but for now fixing the build is a good first step :).
