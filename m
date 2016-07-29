From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gogs: init at 20160304-d57a2b9
Date: Fri, 29 Jul 2016 16:38:43 +0000
Message-ID: <13566.c236230114@nixpkgs.nixlore.dev>
In-Reply-To: <13566@nixpkgs.nixlore.dev>
References: <13566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13566#issuecomment-236230114
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works fine when I do https://github.com/kamilchm/nixpkgs/commit/c49147407d92a3bf8bce0003a9fdcb2a979e5fec
But I wonder if there could be a better way to use `templates` and `public` than linking it in `PWD`?
Maybe we should use `go-bindata` to embed static files into the binary? https://github.com/gogits/gogs/blob/master/Makefile#L46

PS. Don't forget to add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes ;)
