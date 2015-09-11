From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stopping display-manager leads to black screen on 15.09
Date: Fri, 11 Sep 2015 07:37:54 +0000
Message-ID: <9755.c139474672@nixpkgs.nixlore.dev>
In-Reply-To: <9755@nixpkgs.nixlore.dev>
References: <9755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9755#issuecomment-139474672
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a problem with xf86-video-intel since the last release, 2.99.917.
I switched back to that version and the problem is gone.  I'd like to
try git HEAD and failing that, bisect.
