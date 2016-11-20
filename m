From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: init
Date: Sun, 20 Nov 2016 22:40:00 +0000
Message-ID: <20429.rc88813816@nixpkgs.nixlore.dev>
In-Reply-To: <20429.rc88792760@nixpkgs.nixlore.dev>
References: <20429@nixpkgs.nixlore.dev> <20429.rc88792760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20429#discussion_r88813816
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/boinc/client.nix b/nixos/modules/services/computing/boinc/client.nix
> @@ -0,0 +1,88 @@
> [...]
> +      allowRemoteGuiRpc = mkOption {
> +        type = types.bool;
> +        default = false;
> +        example = true;
> +        description = ''
> +          If set to true, any remote host can connect to and control this BOINC
> +          client (subject to password authentication). If instead set to false,
> +          only the hosts listed in <varname>dataDir<varname>/remote_hosts.cfg will be allowed to

Good spotting, thanks
