From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils-8.31 is broken on musl
Date: Sun, 21 Apr 2019 20:58:31 +0000
Message-ID: <59934.c485281961@nixpkgs.nixlore.dev>
In-Reply-To: <59934@nixpkgs.nixlore.dev>
References: <59934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59934#issuecomment-485281961
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's curious. Investigating...

EDIT: seems broken for cross(-musl), pkgsMusl.coreutils does work.
