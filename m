From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iosevka, iosevka-bin: 2.3.3 -> 3.2.2
Date: Sun, 24 May 2020 11:26:51 +0000
Message-ID: <88533.rc429626409@nixpkgs.nixlore.dev>
In-Reply-To: <88533.patch.26d56baf0eae@nixpkgs.nixlore.dev>
References: <88533@nixpkgs.nixlore.dev> <88533.patch.26d56baf0eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88533#discussion_r429626409
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/package.json b/pkgs/data/fonts/iosevka/package.json
> @@ -1,26 +1,29 @@
>  {
>  	"name": "iosevka-build-deps",
> -	"version": "2.3.3",
> +	"version": "3.0.1",

Should we have 

```json
"engines": {
	"node": ">=12.16.0"}
```

here?
