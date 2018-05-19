From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.dpdk: 17.05.1 -> 17.11.2
Date: Sat, 19 May 2018 15:14:15 +0000
Message-ID: <40774.c390411604@nixpkgs.nixlore.dev>
In-Reply-To: <40774@nixpkgs.nixlore.dev>
References: <40774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40774#issuecomment-390411604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40774&attempt_id=4241f984-a39e-4fcb-ad6a-4bc6fbaade3d)

Attempted: linuxPackages.dpdk, linuxPackages.odp-dpdk, linuxPackages.pktgen

Partial log (click to expand)
```
/nix/store/5vw5dd09438rqwqzgwz7q4f1r1vbl29k-odp-dpdk-1.19.0.0_DPDK_17.11/bin/odp_ipsec_api_run_esp_out.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/5vw5dd09438rqwqzgwz7q4f1r1vbl29k-odp-dpdk-1.19.0.0_DPDK_17.11/bin/odp_ipsec_api_run_esp_tun_in.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/5vw5dd09438rqwqzgwz7q4f1r1vbl29k-odp-dpdk-1.19.0.0_DPDK_17.11/bin/odp_ipsec_api_run_esp_tun_out.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/5vw5dd09438rqwqzgwz7q4f1r1vbl29k-odp-dpdk-1.19.0.0_DPDK_17.11/bin/odp_ipsec_api_run_live.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/5vw5dd09438rqwqzgwz7q4f1r1vbl29k-odp-dpdk-1.19.0.0_DPDK_17.11/bin/odp_ipsec_api_run_router.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/5vw5dd09438rqwqzgwz7q4f1r1vbl29k-odp-dpdk-1.19.0.0_DPDK_17.11/bin/odp_ipsec_api_run_simple.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/5vw5dd09438rqwqzgwz7q4f1r1vbl29k-odp-dpdk-1.19.0.0_DPDK_17.11...
/nix/store/yrlii48mhn69p5w1zaqxaq2rmqrf3s3k-dpdk-17.11.2-4.14.41
/nix/store/5vw5dd09438rqwqzgwz7q4f1r1vbl29k-odp-dpdk-1.19.0.0_DPDK_17.11
/nix/store/yx3kdfq3zningnnbckh8vzax6ka8abzg-pktgen-3.5.0
```
