From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 25 Dec 2026 16:40:03 +0000
Message-ID: <579760.rc5056093469@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4803793853@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4803793853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r5056093469
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
> @@ -862,4 +864,8 @@ The following compliance items are not yet automated and must be verified manual
>    A service with `warnings = [ "..." ]` must surface the warning to the user.
>    On NixOS these are `builtins.warn` messages emitted during evaluation.
>  
> +- **sharedDir is writable by every service user.**

Fixed, made it sound better like the testers may run as distinct users.
