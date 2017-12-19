From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Vala cleanup
Date: Tue, 19 Dec 2017 07:38:21 +0000
Message-ID: <32833.rc157681016@nixpkgs.nixlore.dev>
In-Reply-To: <32833.rc157680202@nixpkgs.nixlore.dev>
References: <32833@nixpkgs.nixlore.dev> <32833.rc157680202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32833#discussion_r157681016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
> @@ -59,6 +53,12 @@ in rec {
>      sha256  = "16cjybjw100qps6jg0jdyjh8hndz8a876zmxpybnf30a8vygrk7m";
>    };
>  
> +  vala_0_36 = generic {

Hmm, you are right, I must have confused it with 0.26.
