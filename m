From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 5.124 -> 5.125
Date: Sat, 31 Mar 2018 23:16:26 +0000
Message-ID: <38265.c377730245@nixpkgs.nixlore.dev>
In-Reply-To: <38265@nixpkgs.nixlore.dev>
References: <38265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38265#issuecomment-377730245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38265&attempt_id=5585104c-7938-45ef-8e72-d2b3e465f19f)

Attempted: byobu

Partial log (click to expand)
```
/nix/store/8s6pr1z14m3377jw1ffcpnjc91blawr0-byobu-5.125/lib/byobu/disk: interpreter directive changed from "/bin/sh -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh -e"
/nix/store/8s6pr1z14m3377jw1ffcpnjc91blawr0-byobu-5.125/lib/byobu/battery: interpreter directive changed from "/bin/sh -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh -e"
/nix/store/8s6pr1z14m3377jw1ffcpnjc91blawr0-byobu-5.125/lib/byobu/load_average: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/8s6pr1z14m3377jw1ffcpnjc91blawr0-byobu-5.125/lib/byobu/custom: interpreter directive changed from "/bin/sh -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh -e"
/nix/store/8s6pr1z14m3377jw1ffcpnjc91blawr0-byobu-5.125/lib/byobu/disk_io: interpreter directive changed from "/bin/sh -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh -e"
/nix/store/8s6pr1z14m3377jw1ffcpnjc91blawr0-byobu-5.125/lib/byobu/uptime: interpreter directive changed from "/bin/sh -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh -e"
/nix/store/8s6pr1z14m3377jw1ffcpnjc91blawr0-byobu-5.125/lib/byobu/services: interpreter directive changed from "/bin/sh -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh -e"
/nix/store/8s6pr1z14m3377jw1ffcpnjc91blawr0-byobu-5.125/lib/byobu/session: interpreter directive changed from "/bin/sh -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh -e"
/nix/store/8s6pr1z14m3377jw1ffcpnjc91blawr0-byobu-5.125/share/byobu/tests/byobu-time-notifications: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/8s6pr1z14m3377jw1ffcpnjc91blawr0-byobu-5.125
```
