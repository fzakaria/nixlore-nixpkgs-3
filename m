From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 13:49:56 +0000
Message-ID: <86471.rc418548926@nixpkgs.nixlore.dev>
In-Reply-To: <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418548926
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -0,0 +1,295 @@
> +# This test verifies that we can request and assign IPv6 prefixes from upstream
> +# (e.g. ISP) routers.
> +# The setup contains of three VMs. One for the ISP, as your residential router

```suggestion
# The setup consists of three VMs. One for the ISP, as your residential router
```
