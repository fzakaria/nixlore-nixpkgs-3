From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernix: v0.2.0
Date: Wed, 29 Apr 2020 00:15:29 +0000
Message-ID: <73385.rc416999820@nixpkgs.nixlore.dev>
In-Reply-To: <73385.patch.c07a4675a3b0@nixpkgs.nixlore.dev>
References: <73385@nixpkgs.nixlore.dev> <73385.patch.c07a4675a3b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73385#discussion_r416999820
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubernix/default.nix b/pkgs/applications/networking/cluster/kubernix/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  cargoSha256 = "0n5k0ganbl6rwqskwdgvvxplwwzj5h90k9brkla4nq5w2rlqnrjl";
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Single dependency Kubernetes clusters for local testing, experimenting and development";
> +    homepage = https://github.com/saschagrunert/kubernix;

```suggestion
    homepage = "https://github.com/saschagrunert/kubernix";
```
