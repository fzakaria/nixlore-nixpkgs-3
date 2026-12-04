From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 04 Dec 2026 18:05:09 +0000
Message-ID: <579760.rc4803793853@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.4f9a8f8a1ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4803793853
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204180509.nzj2YS53NAfCm_hTNU_M-OGuFdrpNsoBBg6NSrJ_fr8@z>

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -862,4 +864,8 @@ The following compliance items are not yet automated and must be verified manual
>    A service with `warnings = [ "..." ]` must surface the warning to the user.
>    On NixOS these are `builtins.warn` messages emitted during evaluation.
>  
> +- **sharedDir is writable by every service user.**

I'm not 100% sure I understand what `sharedDir` is here, it's only a dir for the testers? or it's something that the new identity submodule uses?

If only for the tests, I think it would be useful to mention that fact here, where the term is first used/defined 🤔
