From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.{or,and} -> lib.{bor,band}
Date: Wed, 03 May 2017 09:16:01 +0000
Message-ID: <25475.c298860593@nixpkgs.nixlore.dev>
In-Reply-To: <25475@nixpkgs.nixlore.dev>
References: <25475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25475#issuecomment-298860593
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really see a strong reason to mess with these names. Also the names `band` and `bor` are super ugly. The parsing ambiguity can be avoided by using `lib.or`.
