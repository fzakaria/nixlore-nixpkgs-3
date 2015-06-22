From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added popcorntime package
Date: Mon, 22 Jun 2015 21:51:09 +0000
Message-ID: <8423.c114274795@nixpkgs.nixlore.dev>
In-Reply-To: <8423@nixpkgs.nixlore.dev>
References: <8423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8423#issuecomment-114274795
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: Same here. Or even broader, I sometimes question linux packaging ecosystem in general :-)

@bobvanderlinden: Interesting. That sounds similar to what I did with a grails app at work. See fetchGrailsAppDeps in this example: https://gist.github.com/bjornfor/3f2fda1b1ce077225df5#file-grails-app-nix. Yeah, it doesn't re-use build dependencies (it downloads it for each app), but who cares. I will gladly let machines do more work if it means I can do less.
