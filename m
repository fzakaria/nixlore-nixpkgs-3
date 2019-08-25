From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Sun, 25 Aug 2019 12:42:48 +0000
Message-ID: <67232.rc317396578@nixpkgs.nixlore.dev>
In-Reply-To: <67232.patch.ba37b3c622da@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev> <67232.patch.ba37b3c622da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#discussion_r317396578
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing-nspawn-container.xml b/nixos/doc/manual/installation/installing-nspawn-container.xml
> @@ -0,0 +1,32 @@
> +<section xmlns="http://docbook.org/ns/docbook"
> +         version="5.0"
> +         xml:id="sec-installing-nspawn-container">
> + <title>Installing into a nspawn container</title>
> +
> + <para>
> +  Installing NixOS into a systemd nspawn container possible if nix is installed

```suggestion
  Installing NixOS into a systemd nspawn container is possible if nix is installed
```
