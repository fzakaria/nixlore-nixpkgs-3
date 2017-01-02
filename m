From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.33 -> 1.35
Date: Mon, 02 Jan 2017 23:52:10 +0000
Message-ID: <21598.rc94351236@nixpkgs.nixlore.dev>
In-Reply-To: <21598.patch.76d37ce3b74d@nixpkgs.nixlore.dev>
References: <21598@nixpkgs.nixlore.dev> <21598.patch.76d37ce3b74d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21598#discussion_r94351236
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -1,25 +1,23 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "00y48ww40x73xpdvkzfhllwvbh9a2ffmmkc6ri9343wvmb53laqk";
> +    sha256 = "15dmppb7qgr3vg76dsv770l51lmsl8n8k3rvbnhhks5a2cz0kf2i";
>    };
>  
> -  goDeps = ./deps.nix;
> -
>    meta = {

You could use `meta = with stdenv.lib; ...` to make it a little less verbose.
