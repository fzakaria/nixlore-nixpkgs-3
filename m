From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackage.firebase-tools: init at 3.9.1
Date: Thu, 16 Mar 2017 16:39:10 +0000
Message-ID: <23931.rc106468430@nixpkgs.nixlore.dev>
In-Reply-To: <23931@nixpkgs.nixlore.dev>
References: <23931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23931#discussion_r106468430
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
> @@ -15,6 +15,7 @@
>  , "eslint"
>  , "emojione"
>  , "fetch-bower"
> +, "firebase-tools"

an alias in `all-packages.nix` would be nice:

```
  firebase-tools = nodePackages.firebase-tools;
```
