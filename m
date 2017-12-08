From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildkite: allow configuration and actual use of agent-specific hooks
Date: Fri, 08 Dec 2017 21:40:43 +0000
Message-ID: <32387.rc155881824@nixpkgs.nixlore.dev>
In-Reply-To: <32387.rc155831244@nixpkgs.nixlore.dev>
References: <32387@nixpkgs.nixlore.dev> <32387.rc155831244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32387#discussion_r155881824
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -31,6 +31,14 @@ in
>          '';
>        };
>  
> +      hooks-path = mkOption {

As you can see, the immediately following option is called `meta-data`.

I erred on the side of following the particular author's naming convention.

Should it be ignored?
