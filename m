From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Tue, 29 Aug 2017 07:56:56 +0000
Message-ID: <28428.rc135718278@nixpkgs.nixlore.dev>
In-Reply-To: <28428.patch.2ba4bc70fc36@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.patch.2ba4bc70fc36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r135718278
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +      src = fetchurl {
> +        url = makePypiUrl { inherit pname version; };
> +        sha256 = "0k6hm3vmqh1d3wr9rryyif5n4rzvcffdlb1k4jvzp7g4996d3ccm";
> +      };
> +    });
> +
> +  makePypiUrl = { pname, version }:

fetchPypi
