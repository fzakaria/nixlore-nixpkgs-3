From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Thu, 25 Oct 2018 12:42:38 +0000
Message-ID: <47684.rc228156294@nixpkgs.nixlore.dev>
In-Reply-To: <47684.patch.5a8bddf16c60@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.patch.5a8bddf16c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228156294
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22068,6 +22068,57 @@ with pkgs;
>                  );
>      }).config.system.build;
>  
> +
> +  /*
> +   * Run a NixOS VM network test.
> +   *
> +   * This is equivalent to  import ./make-test.nix  from the NixOS manual

Nitpick:
```
`import ./make-test.nix`
```
instead of two spaces to keep consistency.
