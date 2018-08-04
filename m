From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove composableDerivation, closes #18763
Date: Sat, 04 Aug 2018 15:11:30 +0000
Message-ID: <44116.rc207711113@nixpkgs.nixlore.dev>
In-Reply-To: <44116.patch.d021f001eca0@nixpkgs.nixlore.dev>
References: <44116@nixpkgs.nixlore.dev> <44116.patch.d021f001eca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44116#discussion_r207711113
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -123,14 +123,14 @@ let
> [...]
>        maybeAttrNullable maybeAttr ifEnable checkFlag getValue
>        checkReqs uniqList uniqListExt condConcat lazyGenericClosure
>        innerModifySumArgs modifySumArgs innerClosePropagation
>        closePropagation mapAttrsFlatten nvs setAttr setAttrMerge
>        mergeAttrsWithFunc mergeAttrsConcatenateValues
>        mergeAttrsNoOverride mergeAttrByFunc mergeAttrsByFuncDefaults
>        mergeAttrsByFuncDefaultsClean mergeAttrBy prepareDerivationArgs
> -      nixType imap overridableDelayableArgs;

`prepareDerivationArgs`  (L133) is removed
