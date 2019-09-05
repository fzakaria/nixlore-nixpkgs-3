From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: build with python3 by default
Date: Thu, 05 Sep 2019 10:12:32 +0000
Message-ID: <68110.c528297025@nixpkgs.nixlore.dev>
In-Reply-To: <68110@nixpkgs.nixlore.dev>
References: <68110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68110#issuecomment-528297025
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree we should have that at some point. The only thing that concerns me a bit that even archlinux, who were early python3 adopters, build weechat with python2

Last time I checked (about a month ago) they were building a lot of applications with python2, but I'm no arch user, so could've been a false impression.

> On the other hand it seems that most of the python2-only scripts seems quite old: https://weechat.org/scripts/stable/language/python2-only/

After taking a look at the list, I didn't find any of our currently supported plugins in there. However I guess I should check all of the python stuff manually (just checked `wee-slack` and looked if any of our plugins require python2).
