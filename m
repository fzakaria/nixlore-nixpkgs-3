From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn-auth-ldap: init at 2.0.3
Date: Thu, 02 Nov 2017 18:25:48 +0000
Message-ID: <31108.rc148621348@nixpkgs.nixlore.dev>
In-Reply-To: <31108.rc148455989@nixpkgs.nixlore.dev>
References: <31108@nixpkgs.nixlore.dev> <31108.rc148455989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31108#discussion_r148621348
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn/openvpn-auth-ldap.nix b/pkgs/tools/networking/openvpn/openvpn-auth-ldap.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "LDAP authentication plugin for OpenVPN";
> +    homepage = https://github.com/threerings/openvpn-auth-ldap;
> +    license = [
> +      licenses.asl20
> +      licenses.bsd3
> +    ];

Sure, I will add myself to the maintainers line.
