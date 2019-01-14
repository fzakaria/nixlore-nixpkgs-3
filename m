From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_6, llvm_7: build all default targets
Date: Mon, 14 Jan 2019 19:21:33 +0000
Message-ID: <53941.c454128268@nixpkgs.nixlore.dev>
In-Reply-To: <53941@nixpkgs.nixlore.dev>
References: <53941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53941#issuecomment-454128268
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming it evals, :+1: :).

On Mon, 14 Jan 2019 17:35:49 +0000 (UTC), Orivej Desh <notifications@github.com> wrote:
> orivej commented on this pull request.
>
>
>
> > @@ -28,9 +26,6 @@ let
>    shortVersion = with stdenv.lib;
>      concatStringsSep "." (take 1 (splitString "." release_version));
>
> -  inherit
> -    (import ../common.nix { inherit (stdenv) lib; })
> -    llvmBackendList;
>
> No, indeed. Removed.
>
> --
> You are receiving this because your review was requested.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/53941#discussion_r247586718Non-text part: text/html
