From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add support for building on Mac OS X 10.10 (Yosemite)
Date: Thu, 08 Jan 2015 23:01:49 +0000
Message-ID: <5648.c69266174@nixpkgs.nixlore.dev>
In-Reply-To: <5648@nixpkgs.nixlore.dev>
References: <5648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5648#issuecomment-69266174
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This really needs to be split into multiple commits/pull requests(clang,llvm,qt5,etc...).  Some of these changes do not appear to be Darwin specific, but are lumped in.  In some cases I can't tell if files are being added or bumped to a new version in a seperate file (clang,qt5,etc...).
