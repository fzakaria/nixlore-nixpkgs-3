From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brgenml1cupswrapper: fix regression and improvements
Date: Sat, 16 Apr 2016 19:48:08 +0000
Message-ID: <14758.c210882709@nixpkgs.nixlore.dev>
In-Reply-To: <14758@nixpkgs.nixlore.dev>
References: <14758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14758#issuecomment-210882709
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice, however the [_package init_ commit](https://github.com/NixOS/nixpkgs/pull/7596/commits/f4cc2c6fb7fa1f56eb253f43a9f0b1a3c4062861) it relies on has not made it to the 16.03 release. I
had to cherry pick it on top of my local snapshot. Thanks for the quick merge. It would definitely
be nice for it to be backported assuming potential users. Let me know if I can do anything to
help with it.
