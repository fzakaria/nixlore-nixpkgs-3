From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Added makeSymlinks function
Date: Wed, 19 Feb 2014 00:25:20 +0000
Message-ID: <1772.c35452597@nixpkgs.nixlore.dev>
In-Reply-To: <1772@nixpkgs.nixlore.dev>
References: <1772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1772#issuecomment-35452597
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand what you mean, of course i can use any of the suggested implementations(except buildEnv), i can even use mkDerivation, but this does not solve anything. Current solutions for symlinking files are all over the place and way to speciffic and i can't see how some function from xorg should be used in totally different context. This pull-request tries to generalize functionality and i think we should consider how to improve this.
