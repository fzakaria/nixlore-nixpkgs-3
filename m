From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv: add "extraBindMounts" option?
Date: Sun, 04 Oct 2015 11:30:05 +0000
Message-ID: <10204.c145337702@nixpkgs.nixlore.dev>
In-Reply-To: <10204@nixpkgs.nixlore.dev>
References: <10204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10204#issuecomment-145337702
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, we can even have both (runtime and buildtime, implemented via prepending additional flags). Either way, seems a nice idea! I think I can implement it on Monday evening, of course if you want to take on it sooner I don't mind. Ruby script should be fairly straightforward to modify -- it has a dict of "things to be mounted" somewhere.
