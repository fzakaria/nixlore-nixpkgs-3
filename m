From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ffmpeg-normalize: init at 1.15.7
Date: Sat, 14 Mar 2020 22:09:51 +0000
Message-ID: <82595.rc392623212@nixpkgs.nixlore.dev>
In-Reply-To: <82595.r374757282@nixpkgs.nixlore.dev>
References: <82595@nixpkgs.nixlore.dev> <82595.r374757282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82595#discussion_r392623212
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-normalize/default.nix b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  propagatedBuildInputs = [ ffmpeg tqdm ];
> +
> +  meta = {
> +    description = "Normalize audio via ffmpeg";
> +    homepage = "https://github.com/slhck/ffmpeg-normalize";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ prusnak ];

```suggestion
    maintainers = with maintainers; [ prusnak ];
```
