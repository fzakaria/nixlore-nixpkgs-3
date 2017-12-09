From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildkite: allow configuration and actual use of agent-specific hooks
Date: Sat, 09 Dec 2017 12:58:24 +0000
Message-ID: <32387.rc155922041@nixpkgs.nixlore.dev>
In-Reply-To: <32387.rc155831244@nixpkgs.nixlore.dev>
References: <32387@nixpkgs.nixlore.dev> <32387.rc155831244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32387#discussion_r155922041
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildkite-agent.nix b/nixos/modules/services/continuous-integration/buildkite-agent.nix
> @@ -31,6 +31,14 @@ in
>          '';
>        };
>  
> +      hooks-path = mkOption {

`meta-data` should also be renamed, but that's out of scope for this PR.
