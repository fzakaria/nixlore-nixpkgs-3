From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.11 -> 7.2.12
Date: Fri, 16 Nov 2018 12:30:32 +0000
Message-ID: <50014.rc234188606@nixpkgs.nixlore.dev>
In-Reply-To: <50014.patch.631541852318@nixpkgs.nixlore.dev>
References: <50014@nixpkgs.nixlore.dev> <50014.patch.631541852318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50014#discussion_r234188606
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
> @@ -227,7 +227,7 @@ in {
>    # We can't update the darwin versions because they simply don't compile at
>    # all due to a bug in the intl extensions.
>    #
> -  # The bug so far is present in 7.1.21, 7.1.22, 7.1.23, 7.2.9, 7.2.10, 7.2.11.
> +  # The bug so far is present in 7.1.21, 7.1.22, 7.1.23, 7.2.9, 7.2.10, 7.2.12.

```suggestion
  # The bug so far is present in 7.1.21, 7.1.22, 7.1.23, 7.2.9, 7.2.10, 7.2.11.
```
@ryantm can you accept this proposed change? Then it creates a new commit that needs to be squasched when merging.
