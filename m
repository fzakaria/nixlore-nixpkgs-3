From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Sat, 29 Aug 2026 15:40:26 +0000
Message-ID: <525356.rc3886975881@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3886975881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260829154026.1I7YL2QcSk2-W7UmInaUOm9KqJDsTYEMJoaYXNZ6USs@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    colorama
> +    impacket
> +    platformdirs
> +    psutil
> +    requests
> +    toml
> +  ];
> +

```suggestion

  propagatedBuildInputs = [
    net-snmp
    smbclient-ng
    redis
    sslscan
    smbmap
    curl
    seclists
    onesixtyone
    nbtscan
    nikto
    whatweb
    enum4linux-ng
    dnsrecon
  ];

```
