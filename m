From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cortextool: init at version 0.1.4
Date: Tue, 24 Nov 2020 22:13:51 +0000
Message-ID: <87627.rc529926670@nixpkgs.nixlore.dev>
In-Reply-To: <87627.patch.b45ba12eeb49@nixpkgs.nixlore.dev>
References: <87627@nixpkgs.nixlore.dev> <87627.patch.b45ba12eeb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87627#discussion_r529926670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cortex/cortextool.nix b/pkgs/servers/monitoring/cortex/cortextool.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A powerful command line tool for interacting with cortex";
> +    homepage = "https://github.com/grafana/cortextool";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ekpdt ];
> +  };
> +}

```suggestion
}

```
