From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Tue, 13 Nov 2018 03:00:56 +0000
Message-ID: <49206.c438113300@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-438113300
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I've run into this problem again.

As far as I can tell, it only occurs when building with `stack` when many other packages have already been built with stack (using different lts and compiler combinations).

I'm going to reopen this since it doesn't seem like it is fixed just by upgrading to a newer version of nixpkgs.

When I have more time I'm going to try to dig more into this to figure out what is going on.
