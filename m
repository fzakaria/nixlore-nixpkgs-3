From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/trickster: init
Date: Fri, 01 Nov 2019 12:59:35 +0000
Message-ID: <72415.rc341561705@nixpkgs.nixlore.dev>
In-Reply-To: <72415.patch.4adb3dd7decf@nixpkgs.nixlore.dev>
References: <72415@nixpkgs.nixlore.dev> <72415.patch.4adb3dd7decf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72415#discussion_r341561705
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/trickster.nix b/nixos/tests/trickster.nix
> @@ -0,0 +1,29 @@
> +import ./make-test.nix ({ pkgs, ... }: {
> +  name = "trickster";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ maintainers."1000101" ];

```suggestion
    maintainers = [ "1000101" ];
```
