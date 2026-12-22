From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 08:45:06 +0000
Message-ID: <604293.rc5014181972@nixpkgs.nixlore.dev>
In-Reply-To: <604293.patch.732b68bed30b@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.patch.732b68bed30b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5014181972
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222084506.2B4u9nQL7gjoEs9UECk88yy4qn8YpZE34brJ-djke58@z>

> diff --git a/nixos/tests/pumpkin.nix b/nixos/tests/pumpkin.nix
> @@ -42,5 +42,6 @@ in
>    meta.maintainers = with lib.maintainers; [
>      DerGrumpf
>      jk
> +    mael-queau

Same with the test. Should be a separate module change commit, together with the Module change, but you changed nothing to it so I myself consider it unnecessary to add you, if you don't have the intend to maintain it in the future.
