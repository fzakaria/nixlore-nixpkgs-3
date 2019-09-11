From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ammonite "exec" format issue on fish
Date: Wed, 11 Sep 2019 02:22:56 +0000
Message-ID: <68151.c530192172@nixpkgs.nixlore.dev>
In-Reply-To: <68151@nixpkgs.nixlore.dev>
References: <68151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68151#issuecomment-530192172
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`exec` depends on the shell being used. (Since it is a built-in of each(?) shell)

https://fishshell.com/docs/current/commands.html#exec exec(1)

https://www.gnu.org/savannah-checkouts/gnu/bash/manual/bash.html#index-exec
