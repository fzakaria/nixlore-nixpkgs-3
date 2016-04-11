From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular now extremely slow at rendering EPUB documents
Date: Mon, 11 Apr 2016 19:54:38 +0000
Message-ID: <9644.c208529445@nixpkgs.nixlore.dev>
In-Reply-To: <9644@nixpkgs.nixlore.dev>
References: <9644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9644#issuecomment-208529445
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also my feeling after many build attempts. The okular as an epub reader has room for improvement :-). I would recommend to use calibre viewer instead.
Okular's implementaion relies on the bloated QTextDocument, a class that can manage _enriched_ html-like documents, undo-redo and more...
Most probably that class received extra features (or even bugfixes) at the cost of efficiency.
