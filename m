From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Amazon Images for Aarch64
Date: Wed, 04 Sep 2019 15:45:00 +0000
Message-ID: <62042.rc320834526@nixpkgs.nixlore.dev>
In-Reply-To: <62042.rc290350770@nixpkgs.nixlore.dev>
References: <62042@nixpkgs.nixlore.dev> <62042.rc290350770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62042#discussion_r320834526
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
> @@ -1,279 +1,258 @@
> [...]
> +home_region=us-west-2
> +bucket=nixos-amis
> +
> +regions=(eu-west-1 eu-west-2 eu-west-3 eu-central-1
> +         us-east-1 us-east-2 us-west-1 us-west-2
> +         ca-central-1
> +         ap-southeast-1 ap-southeast-2 ap-northeast-1 ap-northeast-2
> +         ap-south-1 ap-east-1

Yeah, looks like `ap-east-1` and `me-south-1` are currently disabled.
