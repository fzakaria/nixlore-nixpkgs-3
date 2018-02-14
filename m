From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Wed, 14 Feb 2018 22:21:09 +0000
Message-ID: <34980.rc168328953@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r168328953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      RFC 6577 Sender Policy Framework (SPF)
> +      RFC 7281 Authentication-Results Registration for S/MIME
> +      RFC 7293 The Require-Recipient-Valid-Since Header Field
> +      RFC 7489 Domain-based Message Authentication, Reporting, and Conformance (DMARC)
> +      Authenticated Recieved Chain (ARC) (draft-ietf-dmarc-arc-protocol-08)
> +'';
> +    homepage = https://launchpad.net/authentication-results-python;
> +    license = licenses.apl2;

`licenses.asl20`
