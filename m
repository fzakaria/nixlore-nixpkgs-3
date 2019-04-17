From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mptcp: multipath TCP module
Date: Wed, 17 Apr 2019 07:45:09 +0000
Message-ID: <59342.rc276116348@nixpkgs.nixlore.dev>
In-Reply-To: <59342.rc276115890@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev> <59342.rc276115890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342#discussion_r276116348
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mptcp/mptcp_up_raw b/nixos/modules/services/networking/mptcp/mptcp_up_raw
> @@ -0,0 +1,46 @@
> [...]
> +
> +set -ex
> +
> +STATUS=$2
> +
> +# TODO remove
> +echo $PATH
> +env > /tmp/if_up_env

He said in the comment that he is going to remove that.
