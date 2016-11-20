From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boinc service: init
Date: Sun, 20 Nov 2016 03:30:16 +0000
Message-ID: <20429.rc88792760@nixpkgs.nixlore.dev>
In-Reply-To: <20429.patch.db50ae78d0f2@nixpkgs.nixlore.dev>
References: <20429@nixpkgs.nixlore.dev> <20429.patch.db50ae78d0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20429#discussion_r88792760
X-GitHub-Login: joachifm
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

Typo: closing tag should be `</varname>`
