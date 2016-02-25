From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ranger: can't open tar files (less -R: command not found)
Date: Thu, 25 Feb 2016 00:14:42 +0000
Message-ID: <13436.c188529710@nixpkgs.nixlore.dev>
In-Reply-To: <13436@nixpkgs.nixlore.dev>
References: <13436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13436#issuecomment-188529710
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround is set `PAGER` to `less`, and set `LESS` to `-R`.
