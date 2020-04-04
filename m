From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] androidenv: update generated expressions
Date: Sat, 04 Apr 2020 18:20:05 +0000
Message-ID: <82118.c609069190@nixpkgs.nixlore.dev>
In-Reply-To: <82118@nixpkgs.nixlore.dev>
References: <82118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82118#issuecomment-609069190
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it out of scope of this PR to also account for this before it gets merged?

@ijohanne I would prefer to keep it out of scope unless strictly necessary (and I understand it is not).

Once I get back to this PR, I shall check if the tests at https://github.com/svanderburg/nix-androidenvtests/tree/4daacee111d13b69a707618dab6af5c656036d20 still pass and attempt to fix this PR if not. This comes from review earlier in this PR:

> ... Can you try to run the tests in this repository? https://github.com/svanderburg/nix-androidenvtests
>
> ...
>
> If these testcases succeed, then there is nothing holding me back from integrating these changes into Nixpkgs.
