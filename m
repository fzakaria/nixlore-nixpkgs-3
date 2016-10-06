From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-syntax-highlighting: enable build for darwin
Date: Thu, 06 Oct 2016 07:21:46 +0000
Message-ID: <19259.c251886108@nixpkgs.nixlore.dev>
In-Reply-To: <19259@nixpkgs.nixlore.dev>
References: <19259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19259#issuecomment-251886108
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 as @loskutov mentioned, we osx users have to maintain our rc-files and configs by hand with some tricks, since we don't have the beautiful abstrastion of nixos services/modules/etc. The same goes for any service-like package (e.g. postgresql). I've to careful maintain my launchd plist files as long as services don't abstract/support launchd.
