From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: Fix outdated comment on writeTextFile
Date: Sun, 07 Apr 2019 22:41:45 +0000
Message-ID: <59138.rc272855343@nixpkgs.nixlore.dev>
In-Reply-To: <59138.patch.c4c2aa6586ae@nixpkgs.nixlore.dev>
References: <59138@nixpkgs.nixlore.dev> <59138.patch.c4c2aa6586ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59138#discussion_r272855343
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -32,19 +32,23 @@ rec {
> [...]
> -   *   Contents of File
> -   *   ''
> -   *   true
> -   *   "/bin/my-file";
> -   *   true
> +   * writeTextFile {
> +   *   name = "my-file";
> +   *   contents = ''

```suggestion
   *   text = ''
```
