From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages_8_x.re-natal: init at 0.8.2
Date: Sun, 25 Mar 2018 09:37:46 +0000
Message-ID: <37701.rc176934496@nixpkgs.nixlore.dev>
In-Reply-To: <37701.patch.029cffdb5244@nixpkgs.nixlore.dev>
References: <37701@nixpkgs.nixlore.dev> <37701.patch.029cffdb5244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37701#discussion_r176934496
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages-v8.json b/pkgs/development/node-packages/node-packages-v8.json
> @@ -9,6 +9,8 @@
>  , "node-gyp-build"
>  , "node-pre-gyp"
>  , "pnpm"
> +, "react-native-cli"
> +, "re-natal"

```
$ find /nix/store/ikqc7gc5ipq9jr5lharfsqpix5754003-node-re-natal-0.8.2/bin
```

contains no files, how is it supposed to be used?
