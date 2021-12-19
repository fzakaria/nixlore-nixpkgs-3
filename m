From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Sun, 19 Dec 2021 19:42:08 +0000
Message-ID: <21751.c997449514@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-997449514
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've found a solution to this: https://github.com/NixOS/nixpkgs/pull/151357/commits/12cd91d691cb4acac4013666cb64a2e4079508ec#diff-1c3f080fce43dce74a94146b22cf2b6cb88f4a72c3491e82fef185393c152ff7R13

We just need `CC_FOR_BUILD=$CC`
