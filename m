From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclreadline: init at 2.3.8
Date: Tue, 24 Nov 2020 23:43:58 +0000
Message-ID: <66830.rc530015962@nixpkgs.nixlore.dev>
In-Reply-To: <66830.patch.9e28a219fa04@nixpkgs.nixlore.dev>
References: <66830@nixpkgs.nixlore.dev> <66830.patch.9e28a219fa04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66830#discussion_r530015962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tclreadline/default.nix b/pkgs/development/interpreters/tclreadline/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    description = "GNU readline for interactive tcl shells";
> +    homepage = "https://github.com/flightaware/tclreadline";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.all;
> +  };
> +}
> +

```suggestion
}
```
