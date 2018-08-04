From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove composableDerivation, closes #18763
Date: Sat, 04 Aug 2018 15:08:41 +0000
Message-ID: <44116.rc207711048@nixpkgs.nixlore.dev>
In-Reply-To: <44116.patch.d021f001eca0@nixpkgs.nixlore.dev>
References: <44116@nixpkgs.nixlore.dev> <44116.patch.d021f001eca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44116#discussion_r207711048
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -123,14 +123,14 @@ let
>        traceShowValMarked showVal traceCall traceCall2 traceCall3
>        traceValIfNot runTests testAllTrue traceCallXml attrNamesToStr;
>      inherit (misc) maybeEnv defaultMergeArg defaultMerge foldArgs
> -      defaultOverridableDelayableArgs composedArgsAndFun
> +      composedArgsAndFun

 `composedArgsAndFun` is removed from `lib/deprecated.nix` below.
