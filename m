From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-jsonstruct: init at 3.4.0
Date: Tue, 08 Dec 2026 17:24:00 +0000
Message-ID: <478498.rc4844802298@nixpkgs.nixlore.dev>
In-Reply-To: <478498.patch.b176a1c02e62@nixpkgs.nixlore.dev>
References: <478498@nixpkgs.nixlore.dev> <478498.patch.b176a1c02e62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478498#discussion_r4844802298
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208172400.SwnHjbEBJzSebczlH_y6rV1hvhh3Zg8tt9Ht7Oa6n_o@z>

> diff --git a/pkgs/by-name/go/go-jsonstruct/package.nix b/pkgs/by-name/go/go-jsonstruct/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "twpayne";
> +    repo = "go-jsonstruct";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-vxv+UX4nrzDCqABazqYCSPt7qV1pW3ZEkScX9dibzT8=";
> +  };
> +
> +  vendorHash = "sha256-7kwJh0PFrfeXeXx16Sgfq8xsVCjD9GWjQ/7cSNg3SAc=";

```suggestion
  vendorHash = "sha256-7kwJh0PFrfeXeXx16Sgfq8xsVCjD9GWjQ/7cSNg3SAc=";
  
  __structuredAttrs = true;
```
