From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.{tensorflow-probability,dm-sonnet,graph_nets}: init
Date: Sat, 13 Apr 2019 15:45:53 +0000
Message-ID: <59363.rc275122632@nixpkgs.nixlore.dev>
In-Reply-To: <59363.patch.1d00bb137598@nixpkgs.nixlore.dev>
References: <59363@nixpkgs.nixlore.dev> <59363.patch.1d00bb137598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59363#discussion_r275122632
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # https://github.com/tensorflow/probability/commit/77d5957f2f0bdddcb46582799cd9c5c5167a1a40
> +  doCheck = false;
> +  checkPhase = ''
> +    py.test
> +  '';
> +
> +  meta = with lib; {
> +    description = "a library for probabilistic reasoning and statistical analysis";

```suggestion
    description = "Library for probabilistic reasoning and statistical analysis";
```
