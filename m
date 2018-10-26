From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] mosquitto: 1.4.14 ->1.5.3
Date: Fri, 26 Oct 2018 20:16:21 +0000
Message-ID: <49187.c433530655@nixpkgs.nixlore.dev>
In-Reply-To: <49187@nixpkgs.nixlore.dev>
References: <49187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49187#issuecomment-433530655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49187&attempt_id=a1dfe11a-d3c0-4d8a-b5ff-7e075aa75933)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3/bin/mosquitto_sub
shrinking /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3/bin/mosquitto_passwd
shrinking /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3/bin/mosquitto_pub
gzipping man pages under /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3/share/man/
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3/lib  /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3/bin  /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3/sbin
patching script interpreter paths in /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3
checking for references to /build in /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3...
moving /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3/sbin/* to /nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3/bin
/nix/store/2n58hckcri3qj4dc4yvcf25ha5vmmhi6-mosquitto-1.5.3
```
