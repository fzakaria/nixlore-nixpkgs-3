From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] update Kokkinizita packages
Date: Fri, 12 Oct 2018 13:02:56 +0000
Message-ID: <48007.c429317917@nixpkgs.nixlore.dev>
In-Reply-To: <48007@nixpkgs.nixlore.dev>
References: <48007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48007#issuecomment-429317917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48007&attempt_id=dec60ee9-fbe9-4386-9325-09f7c29b32fb)

Attempted: aeolus, tetraproc, zita-alsa-pcmi, zita-convolver, zita-resampler, libclthreads, libclxclient

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/vqcq99bdn26szpsd3zsb3s67p51h4vkb-aeolus-0.9.7/bin
patching script interpreter paths in /nix/store/vqcq99bdn26szpsd3zsb3s67p51h4vkb-aeolus-0.9.7
checking for references to /build in /nix/store/vqcq99bdn26szpsd3zsb3s67p51h4vkb-aeolus-0.9.7...
/nix/store/vqcq99bdn26szpsd3zsb3s67p51h4vkb-aeolus-0.9.7
/nix/store/i5y9fyil7qkikfbhg9giiv2bkplmbfv2-tetraproc-0.8.6
/nix/store/3y5v9ficgdq129lbgwcsswdj69ld1fkx-zita-alsa-pcmi-0.3.2
/nix/store/lcbn8rb3i1yc10r30qq0m3y3bkqw121b-zita-convolver-4.0.3
/nix/store/i5m26i530rm0jzinq367s57xy1ylyfyw-zita-resampler-1.6.2
/nix/store/gz2ia6vpvmnnl7lgf8pp8yh985qhy8ph-libclthreads-2.4.2
/nix/store/l353fy0ymhxd0rr5hsq4n76grj7rxnvh-libclxclient-3.9.2
```
