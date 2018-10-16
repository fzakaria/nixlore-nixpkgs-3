From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Tue, 16 Oct 2018 09:57:32 +0000
Message-ID: <48122.c430177137@nixpkgs.nixlore.dev>
In-Reply-To: <48122@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#issuecomment-430177137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48122&attempt_id=f2bc3ac5-3060-45a8-99d3-22892de58d1e)

Attempted: nixos-build-vms, nixos-enter, nixos-install, nixos-option, nixos-rebuild, nixos-version

The following builds were skipped because they don't evaluate on x86_64-darwin: nixos-generate-config

Partial log (click to expand)
```
copying path '/nix/store/m96ck5z05cwfrvnk12f7xj5rxbg6jadl-boehm-gc-7.6.8' from 'https://cache.nixos.org'...
copying path '/nix/store/wy3m25r5b75ihfpyvs48zjkvjdc3yf71-nix-2.1.3' from 'https://cache.nixos.org'...
building '/nix/store/dh65939vxnyq0zgy449w70i4k8lqyakb-nixos-install.drv'...
building '/nix/store/q924pq801rwwvdwnni4n2yiyf1q9mr16-nixos-rebuild.drv'...
/nix/store/q1qqyrvsliw15ddzvlyahm5w2y1qa8ix-nixos-build-vms
/nix/store/ps5wjqagp06s8bcn414lzmk9kdcr61ya-nixos-enter
/nix/store/gzqi4wlhyhlqjv7859fhrrapgpxfd0ws-nixos-install
/nix/store/gkg34xn55817kid22amlwsqmrxwn65d1-nixos-option
/nix/store/h4sdfj4cnvb42qslqpz7wkk4dr849q9x-nixos-rebuild
/nix/store/jcc18iqz600x82z5y03fk1qyqi0ckbfh-nixos-version
```
