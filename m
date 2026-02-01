From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Sun, 01 Feb 2026 23:27:01 +0000
Message-ID: <486070.rc2752108427@nixpkgs.nixlore.dev>
In-Reply-To: <486070.patch.13f3eb535dd8@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev> <486070.patch.13f3eb535dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#discussion_r2752108427
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260201232701.07bkneEZ6iOa-B97WVEPUO2hRbbtXWiboaNWo42XPb0@z>

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  opencascade-occt,
> +  rapidjson,
> +  vtk,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "cadquery-ocp";
> +  version = "7.8.1.2";
> +  format = "other";

Please set `pyproject = false`
