From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /run/cryptsetup is missing!
Date: Wed, 29 Apr 2020 03:35:57 +0000
Message-ID: <86248.c620972247@nixpkgs.nixlore.dev>
In-Reply-To: <86248@nixpkgs.nixlore.dev>
References: <86248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86248#issuecomment-620972247
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This occurred in the past and was resolved for a period of months through https://github.com/NixOS/nixpkgs/pull/60235. I have also seen this a few times the past month during some re installations.

Though it's pretty much harmless, since the directory is created after the use usage of the command (at least from when I created that PR).
