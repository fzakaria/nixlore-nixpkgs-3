From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] (compilers): add version and pname
Date: Sun, 25 Aug 2019 21:04:23 +0000
Message-ID: <67284.c524663502@nixpkgs.nixlore.dev>
In-Reply-To: <67284@nixpkgs.nixlore.dev>
References: <67284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67284#issuecomment-524663502
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. `pname` now added to gcc.

Note that the `cc-wrapper` doesn't forward the `pname`; I'm not sure if it's worth the hassle.
