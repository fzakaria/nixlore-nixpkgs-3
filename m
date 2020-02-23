From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Sun, 23 Feb 2020 18:43:09 +0000
Message-ID: <75772.rc383028323@nixpkgs.nixlore.dev>
In-Reply-To: <75772.patch.31ae9dd6abb9@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.patch.31ae9dd6abb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r383028323
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      server, can use push and poll behaviour model.
> +
> +      Out-of-box offline sneakernet/floppynet, dead drops, sequential
> +      and append-only CD-ROM/tape storages, air-gapped computers
> +      support. But online TCP daemon with full-duplex resumable data
> +      transmission exists.
> +    '';
> +    homepage = http://www.nncpgo.org/;

```suggestion
    homepage = "http://www.nncpgo.org/";
```
Note: Funny they don't have a valid SSL certificate on their website, while they create an internet security related software :).
