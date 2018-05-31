From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.amazon_kclpy: init at 1.5.0
Date: Thu, 31 May 2018 11:39:49 +0000
Message-ID: <41310.rc192070325@nixpkgs.nixlore.dev>
In-Reply-To: <41310.patch.fdec3e7dce42@nixpkgs.nixlore.dev>
References: <41310@nixpkgs.nixlore.dev> <41310.patch.fdec3e7dce42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41310#discussion_r192070325
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amazon_kclpy/default.nix b/pkgs/development/python-modules/amazon_kclpy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  checkPhase = ''
> +    ${python.interpreter} -m pytest
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Amazon Kinesis Client Library for Python";
> +    homepage = https://github.com/awslabs/amazon-kinesis-client-python;
> +    license = licenses.asl;

This license does not exist.
