From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: 6.8 -> 8.0
Date: Mon, 06 Nov 2017 00:58:13 +0000
Message-ID: <31298.c342020926@nixpkgs.nixlore.dev>
In-Reply-To: <31298@nixpkgs.nixlore.dev>
References: <31298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31298#issuecomment-342020926
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Yeah that's another reason why I stopped going down that path for now and decided on just shipping something working. I think automation would be needed though, otherwise we would need to basically duplicate all the packaging work sage is doing for every update and the package would just stay outdated.

Well, if we had tests, it would probably be enough to just make sure that version is roughly the same for most packages, then just build the correct version (changing only `src`) of the rest.
