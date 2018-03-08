From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 5.121 -> 5.124
Date: Thu, 08 Mar 2018 15:40:42 +0000
Message-ID: <36480.c371525312@nixpkgs.nixlore.dev>
In-Reply-To: <36480@nixpkgs.nixlore.dev>
References: <36480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36480#issuecomment-371525312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36480&attempt_id=e546389f-c04d-4a7e-91f9-0e05cb0ac2de)

Partial log (click to expand)
```
/nix/store/52bfl72s615b9k55jl3wycnjmdk5c89k-byobu-5.124/lib/byobu/color: interpreter directive changed from "/bin/sh -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -e"
/nix/store/52bfl72s615b9k55jl3wycnjmdk5c89k-byobu-5.124/lib/byobu/cpu_temp: interpreter directive changed from "/bin/sh -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -e"
/nix/store/52bfl72s615b9k55jl3wycnjmdk5c89k-byobu-5.124/lib/byobu/cpu_freq: interpreter directive changed from "/bin/sh -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -e"
/nix/store/52bfl72s615b9k55jl3wycnjmdk5c89k-byobu-5.124/lib/byobu/cpu_count: interpreter directive changed from "/bin/sh -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -e"
/nix/store/52bfl72s615b9k55jl3wycnjmdk5c89k-byobu-5.124/lib/byobu/battery: interpreter directive changed from "/bin/sh -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -e"
/nix/store/52bfl72s615b9k55jl3wycnjmdk5c89k-byobu-5.124/lib/byobu/arch: interpreter directive changed from "/bin/sh -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -e"
/nix/store/52bfl72s615b9k55jl3wycnjmdk5c89k-byobu-5.124/lib/byobu/apport: interpreter directive changed from "/bin/sh -e" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh -e"
/nix/store/52bfl72s615b9k55jl3wycnjmdk5c89k-byobu-5.124/share/byobu/tests/byobu-time-notifications: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/52bfl72s615b9k55jl3wycnjmdk5c89k-byobu-5.124...
/nix/store/52bfl72s615b9k55jl3wycnjmdk5c89k-byobu-5.124
```
