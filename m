From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Mon, 22 May 2017 08:26:38 +0000
Message-ID: <25898.rc117688561@nixpkgs.nixlore.dev>
In-Reply-To: <25898.rc117307217@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev> <25898.rc117307217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#discussion_r117688561
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/openstack/openstackclient/default.nix b/pkgs/applications/virtualization/openstack/openstackclient/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit pname version;
> +    sha256 = "79fc71a0234f212fc4cccb53b64763be7753e02c1666957a6210b16e8c68c2f6";
> +  };
> +
> +  # We don't have build requires
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [

hmm, I have to use `fix` instead of `fix'` but I still don't understand (ok, I don't try too much to understand....).
