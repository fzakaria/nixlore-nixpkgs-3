From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Fri, 19 May 2017 11:35:14 +0000
Message-ID: <25898.rc117461004@nixpkgs.nixlore.dev>
In-Reply-To: <25898.rc117307245@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev> <25898.rc117307245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#discussion_r117461004
X-GitHub-Login: nlewo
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

yes
