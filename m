From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Sun, 06 Apr 2025 16:40:04 +0000
Message-ID: <50209.c2781505003@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-2781505003
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you developing on a NixOS system, or another distro that has Nix
installed?

On Sun, Apr 6, 2025, 3:32 AM rht ***@***.***> wrote:

> I need some help/advice. We decided to use services-flake instead of
> devenv to run a postgresql service when I do nix run. My reasoning is
> because this is closer to vanilla nix flake experience than having to run
> a devenv shell.
>
> But how can I also setup a virtualenv in addition to that? Right now, only
> one of the two (either enabling postgres or setting up virtualenv) is
> uncommented:
> https://github.com/rht/zulip/blob/8288c8699b4ab7c8303af3fa089f1459f237562b/flake.nix#L230-L231.
> How to do both?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-2781353212>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAULCYMTXQMPBPU5SKHCXMT2YD7CJAVCNFSM6AAAAABVGRFWQGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDOOBRGM2TGMRRGI>
> .
> You are receiving this because you are subscribed to this thread.Message
> ID: ***@***.***>
> [image: rht]*rht* left a comment (NixOS/nixpkgs#50209)
> <https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-2781353212>
>
> I need some help/advice. We decided to use services-flake instead of
> devenv to run a postgresql service when I do nix run. My reasoning is
> because this is closer to vanilla nix flake experience than having to run
> a devenv shell.
>
> But how can I also setup a virtualenv in addition to that? Right now, only
> one of the two (either enabling postgres or setting up virtualenv) is
> uncommented:
> https://github.com/rht/zulip/blob/8288c8699b4ab7c8303af3fa089f1459f237562b/flake.nix#L230-L231.
> How to do both?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-2781353212>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAULCYMTXQMPBPU5SKHCXMT2YD7CJAVCNFSM6AAAAABVGRFWQGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDOOBRGM2TGMRRGI>
> .
> You are receiving this because you are subscribed to this thread.Message
> ID: ***@***.***>
>
