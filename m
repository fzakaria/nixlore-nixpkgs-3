From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: 3.12.63 -> 3.12.66
Date: Wed, 26 Oct 2016 20:59:56 +0000
Message-ID: <19893.rc85219214@nixpkgs.nixlore.dev>
In-Reply-To: <19893.patch.e5e84ecbbdc2@nixpkgs.nixlore.dev>
References: <19893@nixpkgs.nixlore.dev> <19893.patch.e5e84ecbbdc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19893#discussion_r85219214
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-3.12.nix b/pkgs/os-specific/linux/kernel/linux-3.12.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "3.12.63";
> +  version = "3.12.66";
>    extraMeta.branch = "3.12";
>  
>    src = fetchurl {
>      url = "mirror://kernel/linux/kernel/v3.x/linux-${version}.tar.xz";
> -    sha256 = "0srg7xd68n10b28c3l5qa4dx5qr84ci7fdn48wcj79y7h2s0367x";
> +    sha256 = "0srg71d68n10b28c3l5qa4dx5qr84ci7fdn48wcj79y7h2s0367x";

output path ‘/nix/store/zihhvh6brcji443vi8h2fsdpp2164sxj-linux-3.12.66.tar.xz’ has sha256 hash ‘02nac7sr0c1h10mxp5azlsmz0gsr7qllsn2hibjknhk7jg8ry8cc’ when ‘0srg71d68n10b28c3l5qa4dx5qr84ci7fdn48wcj79y7h2s0367x’ was expected
