From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 1.3.9 -> 1.4
Date: Thu, 19 Apr 2018 01:30:15 +0000
Message-ID: <39095.rc182613705@nixpkgs.nixlore.dev>
In-Reply-To: <39095.rc182517309@nixpkgs.nixlore.dev>
References: <39095@nixpkgs.nixlore.dev> <39095.rc182517309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39095#discussion_r182613705
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/visualvm/default.nix b/pkgs/development/tools/java/visualvm/default.nix
> @@ -1,27 +1,26 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "visualvm-1.3.9";
> +  name = "visualvm-1.4";
>  
>    src = fetchzip {
> -    url = "https://github.com/visualvm/visualvm.src/releases/download/1.3.9/visualvm_139.zip";
> -    sha256 = "1gkdkxssh51jczhgv680i42jjrlia1vbpcqhxvf45xcq9xj95bm5";
> +    url = "https://github.com/visualvm/visualvm.src/releases/download/1.4/visualvm_14.zip";

You know I just realized that I am only changing the url. How do I remove the sources from the nix store to ensure the url actually works when I run nix-build?
