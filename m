From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Thu, 13 Feb 2020 06:22:31 +0000
Message-ID: <78482.c585571283@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-585571283
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieGoldeneEnte thanks for checking the `cmake` logs, I too think these are benign.

I think we are fine. At least we have a platform to iterate on.

I have some `ocaml` experience, and can also look into the `z3` tests in a follow-up later. But we already have more features that `llvmPackages_9` and co.

So this can be landed. Should I squash the commits?
