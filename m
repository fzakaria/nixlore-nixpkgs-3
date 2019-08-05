From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disper: 0.3.1 -> 0.3.1.1
Date: Mon, 05 Aug 2019 02:09:58 +0000
Message-ID: <65855.rc310419806@nixpkgs.nixlore.dev>
In-Reply-To: <65855.rc310382851@nixpkgs.nixlore.dev>
References: <65855@nixpkgs.nixlore.dev> <65855.rc310382851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65855#discussion_r310419806
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/disper/default.nix b/pkgs/tools/misc/disper/default.nix
> @@ -1,9 +1,17 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "apeyser";
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    sha256 = "1kl4py26n95q0690npy5mc95cv1cyfvh6kxn8rvk62gb8scwg9zn";
> +  };
> +
> +  buildInputs = [ python makeWrapper ];

now would be the time to do it :heart:  sure.
