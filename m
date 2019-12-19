From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glirc: init at 2.33.1
Date: Thu, 19 Dec 2019 15:50:00 +0000
Message-ID: <75945.rc359930820@nixpkgs.nixlore.dev>
In-Reply-To: <75945.rc359898466@nixpkgs.nixlore.dev>
References: <75945@nixpkgs.nixlore.dev> <75945.rc359898466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75945#discussion_r359930820
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1327,4 +1327,6 @@ self: super: {
>    haskell-lsp_0_18_0_0 = super.haskell-lsp_0_18_0_0.override { haskell-lsp-types = self.haskell-lsp-types_0_18_0_0; };
>    lsp-test_0_8_2_0 = (dontCheck super.lsp-test_0_8_2_0).override { haskell-lsp = self.haskell-lsp_0_18_0_0; };
>  
> +  glirc = doJailbreak super.glirc;

I have added a comment; is it sufficient?
