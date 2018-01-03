From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: pdf-tools binary server no longer installed
Date: Wed, 03 Jan 2018 17:08:35 +0000
Message-ID: <28468.c355067297@nixpkgs.nixlore.dev>
In-Reply-To: <28468@nixpkgs.nixlore.dev>
References: <28468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28468#issuecomment-355067297
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I'm sorry, you're right. If I take pdf-tools from the `epkgs` argument that `emacsWithPackages` function receives, it works. But it doesn't work if I take it from, for instance, `melpaStablePackages`. This is highly confusing, but okay, I'll manage. Thanks! :)
