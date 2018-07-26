From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rshell: init at 0.0.14
Date: Thu, 26 Jul 2018 05:31:58 +0000
Message-ID: <43881.rc205335529@nixpkgs.nixlore.dev>
In-Reply-To: <43881.rc205326344@nixpkgs.nixlore.dev>
References: <43881@nixpkgs.nixlore.dev> <43881.rc205326344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43881#discussion_r205335529
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rshell/default.nix b/pkgs/development/tools/rshell/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "12gh9l13lwnlp330jl3afy3wgfkpjvdxr43flrg9k9kyyhbr191g";
> +  };
> +
> +  propagatedBuildInputs = [ pyserial pyudev ];
> +
> +  meta = with lib; {
> +    homepage = https://github.com/dhylands/rshell;
> +    description = "Remote Shell for MicroPython ";

Removed it.
