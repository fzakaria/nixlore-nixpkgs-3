From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: add the version component to terraform provider paths
Date: Tue, 06 Feb 2018 20:00:43 +0000
Message-ID: <34497.c363546911@nixpkgs.nixlore.dev>
In-Reply-To: <34497@nixpkgs.nixlore.dev>
References: <34497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34497#issuecomment-363546911
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34497&attempt_id=40f6fe04-4691-40d4-9747-3f5356fd339b)

Partial log (click to expand)
```
/nix/store/353ml9fm6nlxbi83vpdwmwv9h4rzf2xx-terraform-provider-triton-0.4.1/share/go/src/github.com/terraform-providers/terraform-provider-triton/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/353ml9fm6nlxbi83vpdwmwv9h4rzf2xx-terraform-provider-triton-0.4.1/share/go/src/github.com/terraform-providers/terraform-provider-triton/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/353ml9fm6nlxbi83vpdwmwv9h4rzf2xx-terraform-provider-triton-0.4.1/share/go/src/github.com/terraform-providers/terraform-provider-triton/vendor/google.golang.org/genproto/regen.sh: interpreter directive changed from "/bin/bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/353ml9fm6nlxbi83vpdwmwv9h4rzf2xx-terraform-provider-triton-0.4.1/share/go/src/github.com/terraform-providers/terraform-provider-triton/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
/nix/store/353ml9fm6nlxbi83vpdwmwv9h4rzf2xx-terraform-provider-triton-0.4.1/share/go/src/github.com/terraform-providers/terraform-provider-triton/vendor/google.golang.org/grpc/vet.sh: interpreter directive changed from "/bin/bash" to "/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash"
building '/nix/store/876n5qn03xq9qrj1bcnhjmj9pbqdjyly-tf-plugin-env.drv'...
Use of uninitialized value $path in -e at /nix/store/9g4wc31j7a2xp22xpgwr0qssfxahxdzl-builder.pl line 172.
created 73 symlinks in user environment
building '/nix/store/m3y4vqiw3c2fzhb0xm27v1ylqdklal8z-terraform-0.11.3-with-plugins.drv'...
/nix/store/1cjwk79x5b0q8n9sa6bhgkji66ah6xl2-terraform-0.11.3-with-plugins
```
