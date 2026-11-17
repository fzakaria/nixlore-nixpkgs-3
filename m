From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n-task-runner-launcher: 1.5.1 -> 1.6.2
Date: Tue, 17 Nov 2026 16:16:17 +0000
Message-ID: <586440.rc4602372856@nixpkgs.nixlore.dev>
In-Reply-To: <586440.patch.5cb10af53ac8@nixpkgs.nixlore.dev>
References: <586440@nixpkgs.nixlore.dev> <586440.patch.5cb10af53ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586440#discussion_r4602372856
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117161617.Jl82kOrcbh5h4PklkRY6YRx0qZx5lpDW3x150BmemzA@z>

> diff --git a/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix b/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
> @@ -6,16 +6,16 @@
> [...]
>      repo = "task-runner-launcher";
>      tag = finalAttrs.version;
> -    hash = "sha256-7miyoNKsFKcVGvjy4p91NgXVe6WDgNu9KJcFwP2C7H0=";
> +    hash = "sha256-MC4VxZ5Ep0cvRbk/5esC72cm4VtB+pcfGgURQiCXXxU=";
>    };
>  
> -  vendorHash = "sha256-bape7CPvVImmNdj5jso/BfHs17TDIfENTmCvMAT70Es=";
> +  vendorHash = "sha256-MBZgivUnFtWvpA+xgW8LdfzT2qPLj8ROljJ3hgPCwOk=";

Should fix the darwin build.
```suggestion

  # tests bind localhost (httptest, net.Listen)
  __darwinAllowLocalNetworking = true;

```
