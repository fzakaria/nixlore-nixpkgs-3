From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Thu, 29 Oct 2026 18:40:38 +0000
Message-ID: <473285.rc4416456421@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r4416456421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029184038.gLOEGXrblSfgQJoaN6wpy1bUDCRZDzgbxcx6uhjUxSo@z>

> diff --git a/nixos/tests/jelu.nix b/nixos/tests/jelu.nix
> @@ -0,0 +1,20 @@
> +{ lib, ... }:
> +{
> +  name = "jelu";
> +  meta.maintainers = with lib.maintainers; [ m0streng0 ];
> +
> +  nodes.machine = {

```suggestion
  containers.machine = {
```
