From: "parisni" <parisni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update; add readline.vim
Date: Mon, 19 Aug 2019 12:50:33 +0000
Message-ID: <66829.c522558679@nixpkgs.nixlore.dev>
In-Reply-To: <66829@nixpkgs.nixlore.dev>
References: <66829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66829#issuecomment-522558679
X-GitHub-Login: parisni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

improvements are:
1. this only apply to command-mode (does not break the vim philosophy for insert/normal mode)
2. this better implement the readline standard (treats new word as newline does, allows upper/lowercase, make ctrl-w works as expected ...)
