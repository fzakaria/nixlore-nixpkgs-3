From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbstrap: init at 0.36
Date: Tue, 25 Aug 2026 23:21:41 +0000
Message-ID: <551905.rc3858332917@nixpkgs.nixlore.dev>
In-Reply-To: <551905.patch.6ae67a87dabd@nixpkgs.nixlore.dev>
References: <551905@nixpkgs.nixlore.dev> <551905.patch.6ae67a87dabd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551905#discussion_r3858332917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260825232141.PRkpKmPqiPs0SnLMaXWBXH9vsuQb7ILcRNRxokIgt9Y@z>

> diff --git a/pkgs/by-name/xb/xbstrap/package.nix b/pkgs/by-name/xb/xbstrap/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dependencies = with python3Packages; [
> +    colorama
> +    jsonschema
> +    pyyaml
> +    zstandard
> +  ];
> +
> +  __structuredAttrs = true;

```suggestion
  __structuredAttrs = true;

  # has no tests
  doCheck = false;
```
