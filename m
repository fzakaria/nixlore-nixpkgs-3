From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripasso-cursive: init unstable at 2019-08-27
Date: Sat, 24 Aug 2019 17:28:14 +0000
Message-ID: <67402.rc317369120@nixpkgs.nixlore.dev>
In-Reply-To: <67402.patch.2d36aa63fdf5@nixpkgs.nixlore.dev>
References: <67402@nixpkgs.nixlore.dev> <67402.patch.2d36aa63fdf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67402#discussion_r317369120
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ripasso/cursive.nix b/pkgs/tools/security/ripasso/cursive.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cortex";
> +    repo = "ripasso";
> +    sha256 = "0vc56vjlq3xspvk77d4k49z9l6hs5707har7hgij0bs95k7w9lq0";
> +    rev = version;
> +  };
> +
> +  cargoSha256 = "0rsimk36v17fgkd3x9cln8z9hm1qslblzrxfssz6hfqxfm92k73p";

The checksum of this revision's output seems to be `0dwaa106vj7jbgshhqpjabsr0zmkg1a5syzky7jcaasvc7r7njwl`
