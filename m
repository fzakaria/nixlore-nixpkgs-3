From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Add PHP section to index
Date: Fri, 01 May 2020 11:21:13 +0000
Message-ID: <86401.c622350310@nixpkgs.nixlore.dev>
In-Reply-To: <86401@nixpkgs.nixlore.dev>
References: <86401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86401#issuecomment-622350310
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating [`doc/Makefile` to use `--id-prefix`](https://github.com/flokli/nixpkgs/commit/f9c10d4a69b22d842c7ad3db0c40abd7f88960f3), but unfortunately, this also prefixes ALL links in the markdown file, breaking references from `.md` to somewhere outside.

I'll ask upstream pandoc if there's a way around this, but I assume for now we can't namespace `.md` documentation, and need to be super careful with how we name our headings :-/
