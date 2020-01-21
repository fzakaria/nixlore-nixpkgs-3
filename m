From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipxe: ebf2eaf515e46abd43bc798e7e4ba77bfe529218 --> 1.20.1
Date: Tue, 21 Jan 2020 14:15:08 +0000
Message-ID: <78150.rc369023984@nixpkgs.nixlore.dev>
In-Reply-To: <78150.patch.c4df7fa28858@nixpkgs.nixlore.dev>
References: <78150@nixpkgs.nixlore.dev> <78150.patch.c4df7fa28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78150#discussion_r369023984
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ipxe/default.nix b/pkgs/tools/misc/ipxe/default.nix
> @@ -25,8 +25,8 @@ stdenv.mkDerivation {
>    nativeBuildInputs = [ perl cdrkit syslinux xz openssl gnu-efi mtools ];
>  
>    src = fetchgit {
> -    url = https://git.ipxe.org/ipxe.git;
> -    sha256 = "0if3m8h1nfxy4n37cwlfbc5kand52290v80m4zvjppc81im3nr5g";
> +    url = https://github.com/ipxe/ipxe.git;
> +    sha256 = "sha256:0w7h7y97gj9nqvbmsg1zp6zj5mpbbpckqbbx7bpp6k3ahy5fk8zp";

Looks good to me, but why is there a `sha256:` prefix here?
