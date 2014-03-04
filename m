From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: provide a default pager for "psql"
Date: Tue, 04 Mar 2014 19:35:08 +0000
Message-ID: <1681.c36664303@nixpkgs.nixlore.dev>
In-Reply-To: <1681@nixpkgs.nixlore.dev>
References: <1681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1681#issuecomment-36664303
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sudo clears environment variables by default. You'd need something like "env_keep+=PAGER" in your sudoers.

Yes, as I said before, changing "more" to "less" is fine with me.
