From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 23:29:05 +0000
Message-ID: <553364.rc3793075761@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc3792847381@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc3792847381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r3793075761
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816232905.H_61sz2qzUD8vc7pY75VfZrbhc6guu67sgEfwqy7iH8@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +564,100 @@ rec {
>    */
>    getFiles = catAttrs "file";
>  
> +  # Internal helper to transform a raw option set into a documentation attribute set.

right
