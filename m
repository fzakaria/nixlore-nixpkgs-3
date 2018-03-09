From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] prepare for a swtich to `libcardiacarrest`
Date: Fri, 09 Mar 2018 16:12:06 +0000
Message-ID: <36657.c371858326@nixpkgs.nixlore.dev>
In-Reply-To: <36657@nixpkgs.nixlore.dev>
References: <36657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36657#issuecomment-371858326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36657&attempt_id=42bc143a-e692-4824-9692-739ec2ad788b)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/m25payxhl7rfas62bagmn1b7gir026j2-tor-browser-unwrapped-7.5.2
/nix/store/m25payxhl7rfas62bagmn1b7gir026j2-tor-browser-unwrapped-7.5.2/lib/firefox-52.6.0/run-mozilla.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/m25payxhl7rfas62bagmn1b7gir026j2-tor-browser-unwrapped-7.5.2...
running install tests
Mozilla Firefox 52.6.0
/nix/store/23dvzglpf2s1cnpm437w9n31l2c5xmf4-apulse-0.1.11
/nix/store/m25payxhl7rfas62bagmn1b7gir026j2-tor-browser-unwrapped-7.5.2
/nix/store/yabxv1kl4m3zm7h430jqdfsmlwjh7csg-libcardiacarrest-11.0-6
/nix/store/h827vsx97r1x5wi260d5va0hqvkd8hxj-pamixer-1.3.1
/nix/store/vzb0krmysiz8jvwlf81vbzsmxv1aa8v3-vpnc-0.5.3-post-r550
```
