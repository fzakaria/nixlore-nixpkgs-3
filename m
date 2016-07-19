From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package naming guidelines contradiction
Date: Tue, 19 Jul 2016 17:04:01 +0000
Message-ID: <12539.c233699338@nixpkgs.nixlore.dev>
In-Reply-To: <12539@nixpkgs.nixlore.dev>
References: <12539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12539#issuecomment-233699338
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc that's not how I read it: the first stanza clarifies that the `-svn` part is semantically unrelated to the version. That is, you _can't_ "put -svn in the version". The second stanza is a recommendation to use the `-git` tag as a method of putting packages built from arbitrary checkouts in a separate namespace.
