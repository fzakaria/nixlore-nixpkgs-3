From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: findutils tests fails
Date: Mon, 17 Feb 2020 16:05:43 +0000
Message-ID: <80352.c587062386@nixpkgs.nixlore.dev>
In-Reply-To: <80352@nixpkgs.nixlore.dev>
References: <80352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80352#issuecomment-587062386
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle we could re-revert the patch. The tests are not so useful in the first place. But just in case, I'm going to ask: have you considered overriding `findutils` with `doCheck = false` in an overlay? Or you need to use the binary cache?
