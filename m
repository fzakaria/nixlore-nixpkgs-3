From: "2chilled" <2chilled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zk-shell:: init at 1.0.0
Date: Fri, 14 Oct 2016 07:28:11 +0000
Message-ID: <19538.rc83369959@nixpkgs.nixlore.dev>
In-Reply-To: <19538.rc83368902@nixpkgs.nixlore.dev>
References: <19538@nixpkgs.nixlore.dev> <19538.rc83368902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19538#discussion_r83369959
X-GitHub-Login: 2chilled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zk-shell/default.nix b/pkgs/applications/misc/zk-shell/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0zisvvlclsf4sdh7dpqcl1149xbxw6pi1aqcwjbqblgf8m4nm0c7";
> +  };
> +
> +  propagatedBuildInputs = (with pythonPackages; [
> +    ansi kazoo nose six tabulate twitter readline
> +  ]);
> +
> +  doCheck = true;

Set `doCheck` to `false` for now. Thanks for reviewing!
