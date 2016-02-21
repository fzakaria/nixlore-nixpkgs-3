From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish_update_completions is broken
Date: Sun, 21 Feb 2016 19:18:30 +0000
Message-ID: <12822.c186894026@nixpkgs.nixlore.dev>
In-Reply-To: <12822@nixpkgs.nixlore.dev>
References: <12822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12822#issuecomment-186894026
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So based on #12762:

> This doesn't really fix manpath(1) erroring out on NixOS (can't open the manpath configuration file /etc/man_db.conf), but that's a pre-existing issue.

I think the real issue here is `manpath` being broken, not `fish_update_completions`.
