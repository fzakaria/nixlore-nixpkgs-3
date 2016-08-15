From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 2.6.2 -> 2.6.3
Date: Mon, 15 Aug 2016 22:16:15 +0000
Message-ID: <17742.c239946164@nixpkgs.nixlore.dev>
In-Reply-To: <17742@nixpkgs.nixlore.dev>
References: <17742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17742#issuecomment-239946164
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the feedback and sorry for the delay.
I don't use mac neither clang so I can't help much but that line is inside of a `#if defined(__linux__)` block.
See http://git.savannah.gnu.org/cgit/nano.git/tree/src/winio.c#n516
