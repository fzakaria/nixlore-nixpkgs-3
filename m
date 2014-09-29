From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: Remove initialization of exported functions.
Date: Mon, 29 Sep 2014 11:51:08 +0000
Message-ID: <4316.c57149693@nixpkgs.nixlore.dev>
In-Reply-To: <4316@nixpkgs.nixlore.dev>
References: <4316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4316#issuecomment-57149693
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, seeing that `export -f` is actually [documented in GNU parallel](http://www.gnu.org/software/parallel/man.html#EXAMPLE:-Calling-Bash-functions), #4317 is a better fix.
