From: "arizonahanson" <arizonahanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `beforePlugins` removed from vim-utils causes issues for some vim plugins
Date: Thu, 07 May 2020 18:37:47 +0000
Message-ID: <86849.c625427641@nixpkgs.nixlore.dev>
In-Reply-To: <86849@nixpkgs.nixlore.dev>
References: <86849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86849#issuecomment-625427641
X-GitHub-Login: arizonahanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau thanks I am looking into the virtualbox issue, which may be fixed on `unstable` but that channel makes me compile llvm and julia-1.1 - which takes hours and then fails to compile because the tests for julia fail.  so really quite stuck on 19.09 with an outdated virtualbox 6.0 until everything becomes stable. edit: omg I just realized how bad it will be if I have to change distros. declaritive configuration has changed my world. ugh 😞
