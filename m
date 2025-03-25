From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcp: init at 0.9.2
Date: Tue, 25 Mar 2025 05:48:32 +0000
Message-ID: <361923.rc2011355225@nixpkgs.nixlore.dev>
In-Reply-To: <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
References: <361923@nixpkgs.nixlore.dev> <361923.patch.1cc0193e74a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361923#discussion_r2011355225
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250325054832.VlT3t-3g55ygmmqgls5DL9-EVAcxC6ZAn2pswrh9UIs@z>

> diff --git a/pkgs/by-name/qc/qcp/package.nix b/pkgs/by-name/qc/qcp/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    description = "Experimental high-performance remote file copy utility for long-distance internet connections";
> +    homepage = "https://github.com/crazyscot/qcp";
> +    changelog = "https://github.com/crazyscot/qcp/releases/tag/v{version}";
> +    license = lib.licenses.agpl3Only;
> +    maintainers = with lib.maintainers; [ poptart ];
> +    mainProgram = "qcp";
> +  };
> +}

```suggestion
})
```
