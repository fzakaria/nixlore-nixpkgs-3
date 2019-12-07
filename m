From: "pinktrink" <pinktrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.strings.intersperse` -> `lib.lists.intersperse`.
Date: Sat, 07 Dec 2019 04:01:45 +0000
Message-ID: <75102.rc355098143@nixpkgs.nixlore.dev>
In-Reply-To: <75102.rc354887222@nixpkgs.nixlore.dev>
References: <75102@nixpkgs.nixlore.dev> <75102.rc354887222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75102#discussion_r355098143
X-GitHub-Login: pinktrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -3,6 +3,7 @@
>  let
>  
>  inherit (builtins) length;
> +inherit (lib.lists) intersperse;

I went through and have confirmed nothing depends on `lib.strings.intersperse`.
