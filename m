From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findlib: make scripts using `#use "topfind"` work
Date: Fri, 31 Aug 2018 15:05:44 +0000
Message-ID: <45799.c417693318@nixpkgs.nixlore.dev>
In-Reply-To: <45799@nixpkgs.nixlore.dev>
References: <45799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45799#issuecomment-417693318
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this.

If this makes `topkg` work out of the box, can you please simplify the `topkg.run` command accordingly as part of this PR; thanks.

As a minor remark, I find the wording “make [it] work” a bit misleading: it still does not work but is automatically rewritten into something that does; right?
