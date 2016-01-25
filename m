From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Racket package improvements
Date: Mon, 25 Jan 2016 17:12:57 +0000
Message-ID: <12611.c174589466@nixpkgs.nixlore.dev>
In-Reply-To: <12611@nixpkgs.nixlore.dev>
References: <12611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12611#issuecomment-174589466
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are your reasons for adding a `racket-nightly` build?  It's the kind of thing that I would just keep a private expression for.

I'm also concerned about the code replication and maintenance overhead of adding a separate `racket-nightly` expression.  If it's something we ultimately want to add, we might just consider integrating it as parameters/options in the default expression.
