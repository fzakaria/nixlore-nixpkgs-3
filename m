From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernix: v0.2.0
Date: Sat, 16 Nov 2019 13:17:54 +0000
Message-ID: <73385.rc347091232@nixpkgs.nixlore.dev>
In-Reply-To: <73385.rc346463485@nixpkgs.nixlore.dev>
References: <73385@nixpkgs.nixlore.dev> <73385.rc346463485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73385#discussion_r347091232
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernix/default.nix b/pkgs/applications/networking/cluster/kubernix/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "saschagrunert";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "04dzfdzjwcwwaw9min322g30q0saxpq5kqzld4f22fmk820ki6gp";
> +  };
> +
> +  cargoSha256 = "0n5k0ganbl6rwqskwdgvvxplwwzj5h90k9brkla4nq5w2rlqnrjl";
> +  doCheck = false;

Sounds good
