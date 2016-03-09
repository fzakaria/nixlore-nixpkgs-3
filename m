From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: atom: build from source
Date: Wed, 09 Mar 2016 10:21:32 +0000
Message-ID: <6689.c194226026@nixpkgs.nixlore.dev>
In-Reply-To: <6689@nixpkgs.nixlore.dev>
References: <6689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6689#issuecomment-194226026
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because, building atom deterministically from source on nix is hard(or at
least it used to be) and not worth it.

If nix losens constraints to not have fully deterministic inputs for cases
where this is insane from standpoint of the package, would help a lot, but
until then I rather have simple packages created from binary releases, as
completly magical mess that somehow tries to handle all the involved
non-determinism and then breaks with each release...

V sre., 9. mar. 2016 9:59 dop. je oseba Nikita Chernyi <
notifications@github.com> napisala:

> any update on this?
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6689#issuecomment-194190718.
