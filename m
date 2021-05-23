From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sun, 23 May 2021 15:40:41 +0000
Message-ID: <73077.c846582598@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-846582598
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb010g Thanks for this research.

> my proposition to make _libredirect_ not segfault is to statically link libredirect against Musl.

How could that be done?

I searched a bit for `"statically linked .so"`, and found https://musl.openwall.narkive.com/piLvnZjo/how-to-build-libc-a-with-fpic-for-all-archive-members which sounds like what you suggest, but the final answer was:

> This is not intended to be possible, and there are many things that would break. Among them: ...
