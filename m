From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Thu, 18 May 2017 17:30:04 +0000
Message-ID: <25898.rc117307245@nixpkgs.nixlore.dev>
In-Reply-To: <25898.patch.6a883f82ce90@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev> <25898.patch.6a883f82ce90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#discussion_r117307245
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/openstack/openstackclient/default.nix b/pkgs/applications/virtualization/openstack/openstackclient/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    generated."six"
> +  ];
> +
> +  meta = with pkgs.stdenv.lib; {
> +    homepage = "http://docs.openstack.org/developer/python-openstackclient";
> +    license = "License :: OSI Approved :: Apache Software License";
> +    description = "OpenStack Command-line Client";
> +  };

maintainer?
