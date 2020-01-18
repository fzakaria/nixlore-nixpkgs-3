From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp: git rev 2c88e8 (2019-06-09) -> 0.6.1
Date: Sat, 18 Jan 2020 17:53:35 +0000
Message-ID: <77975.rc368239503@nixpkgs.nixlore.dev>
In-Reply-To: <77975.rc368224655@nixpkgs.nixlore.dev>
References: <77975@nixpkgs.nixlore.dev> <77975.rc368224655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77975#discussion_r368239503
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/amp/default.nix b/pkgs/applications/editors/amp/default.nix
> @@ -3,17 +3,16 @@
> [...]
> +  version = "v0.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "jmacdonald";
>      repo = pname;
> -    rev = "2c88e82a88ada8a5fd2620ef225192395a4533a2";
> -    sha256 = "0ha1xiabq31s687gkrnszf3zc7b3sfdl79iyg5ygbc49mzvarp8c";
> +    rev = "e49c71d85a17a8d17423c1ab73758a0f84bcb89a";

Ah you mean in the commit message - hmm I really wonder if that even matters. Is it worth kicking off all the CI resources just to drop a character in the commit message?
