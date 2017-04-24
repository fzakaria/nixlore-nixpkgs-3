From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellAliases are not properly escaped (also escapeShellArg does not handle newlines)
Date: Mon, 24 Apr 2017 08:26:14 +0000
Message-ID: <25143.c296574021@nixpkgs.nixlore.dev>
In-Reply-To: <25143@nixpkgs.nixlore.dev>
References: <25143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25143#issuecomment-296574021
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, then you can probably do `builtin time` or use the absolute path to `time` within the function to avoid recursion. (although I'm not familiar with fish, I don't know how you force the use of a builtin)
