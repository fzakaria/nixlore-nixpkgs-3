From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernix: v0.2.0
Date: Sat, 16 Nov 2019 09:17:11 +0000
Message-ID: <73385.rc347083936@nixpkgs.nixlore.dev>
In-Reply-To: <73385.rc346463485@nixpkgs.nixlore.dev>
References: <73385@nixpkgs.nixlore.dev> <73385.rc346463485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73385#discussion_r347083936
X-GitHub-Login: jonringer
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

I was trying to scope the tests to just the unit tests. the config tests seem to all pass in a sandbox environment.
