From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: 0.22.1 -> 0.24.1
Date: Sat, 04 Nov 2017 18:31:29 +0000
Message-ID: <30266.rc148937957@nixpkgs.nixlore.dev>
In-Reply-To: <30266.rc146378715@nixpkgs.nixlore.dev>
References: <30266@nixpkgs.nixlore.dev> <30266.rc146378715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30266#discussion_r148937957
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/affinity/default.nix b/pkgs/development/python-modules/affinity/default.nix
> @@ -0,0 +1,11 @@
> [...]
> +buildPythonPackage rec {
> +  name = "${pname}-${version}";
> +  pname = "affinity";
> +  version = "0.1.0";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1i6j7kszvnzh5vh9k48cqwx2kzf73a6abgv9s6bf0j2zmfjl2wb6";
> +  };

@FRidh, this appears to be fixed.
