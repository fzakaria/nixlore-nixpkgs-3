From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Fri, 30 Mar 2018 16:12:45 +0000
Message-ID: <34980.rc178319725@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r178319725
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      RFC 6008 DKIM signature identification (header.b)
> +      RFC 6212 Vouch By Reference (VBR)
> +      RFC 6577 Sender Policy Framework (SPF)
> +      RFC 7281 Authentication-Results Registration for S/MIME
> +      RFC 7293 The Require-Recipient-Valid-Since Header Field
> +      RFC 7489 Domain-based Message Authentication, Reporting, and Conformance (DMARC)
> +      Authenticated Recieved Chain (ARC) (draft-ietf-dmarc-arc-protocol-08)
> +'';

indentation
