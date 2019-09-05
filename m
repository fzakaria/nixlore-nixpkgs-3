From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: build with python3 by default
Date: Thu, 05 Sep 2019 11:17:42 +0000
Message-ID: <68110.c528316913@nixpkgs.nixlore.dev>
In-Reply-To: <68110@nixpkgs.nixlore.dev>
References: <68110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68110#issuecomment-528316913
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, short update: rechecked all scripts and it seems as `weechat-xmpp` requires a `xmpppy` with Python3 support, currently investigating if that's possible.

After that we'd need somebody with more darwin experience to fix the build, after that this should be ready IMHO.
