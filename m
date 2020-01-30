From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dino: 2019-10-28 -> 0.1.0
Date: Thu, 30 Jan 2020 18:38:52 +0000
Message-ID: <78789.c580393968@nixpkgs.nixlore.dev>
In-Reply-To: <78789@nixpkgs.nixlore.dev>
References: <78789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78789#issuecomment-580393968
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These (except `libsignal-protocol-c`) are private dependencies of the
> actual dependencies that should neither be propagated nor added
> manually to dino.

Looks like this was merged a bit prematurely, since this hadn't been
addressed.  I'll open a PR to remove them again.
