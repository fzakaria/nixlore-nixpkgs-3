From: "melchips" <melchips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parlatype: init at version 1.6-beta
Date: Fri, 15 Mar 2019 09:32:23 +0000
Message-ID: <57593.c473217779@nixpkgs.nixlore.dev>
In-Reply-To: <57593@nixpkgs.nixlore.dev>
References: <57593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57593#issuecomment-473217779
X-GitHub-Login: melchips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @ryantm for those fixes.

> The nixpkgs policy is to package the latest stable release of a package. Can we change the version to 1.5.6 (the latest stable release) for now?

Sadly, the build system has been changed between those two versions (autotools to meson).
A final release is planned for April (see [https://github.com/gkarsay/parlatype/releases/tag/v1.6-beta](url))

What would be the best course of action ?
- wait for the stable release in April and submit another pull request
- submit this package to the unstable channel instead
- try to port the current stable version

Thanks for your input ^^
