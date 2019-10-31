From: "exFalso" <exFalso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Thu, 31 Oct 2019 15:54:15 +0000
Message-ID: <71529.rc341221352@nixpkgs.nixlore.dev>
In-Reply-To: <71529.rc339316912@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev> <71529.rc339316912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#discussion_r341221352
X-GitHub-Login: exFalso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/intel-sgx.nix b/nixos/modules/hardware/intel-sgx.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +with lib;
> +let
> +  cfg = config.hardware.cpu.intel.sgx;
> +in
> +{
> +  options = {
> +    hardware.cpu.intel.sgx = {

Done
