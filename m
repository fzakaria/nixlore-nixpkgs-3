From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reason: 3.3.2 -> 3.3.3
Date: Mon, 13 Aug 2018 09:29:50 +0000
Message-ID: <44974.c412460638@nixpkgs.nixlore.dev>
In-Reply-To: <44974@nixpkgs.nixlore.dev>
References: <44974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44974#issuecomment-412460638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44974&attempt_id=21af4f66-3685-4e7a-80db-7e9dede2c616)

Attempted: reason

Partial log (click to expand)
```
shrinking /nix/store/8qn2jdpx0smfa0h9m7yds2kda8j3m9pq-ocaml-reason-3.3.3/bin/testOprint
shrinking /nix/store/8qn2jdpx0smfa0h9m7yds2kda8j3m9pq-ocaml-reason-3.3.3/bin/reactjs_jsx_ppx_v2
shrinking /nix/store/8qn2jdpx0smfa0h9m7yds2kda8j3m9pq-ocaml-reason-3.3.3/bin/refmt
shrinking /nix/store/8qn2jdpx0smfa0h9m7yds2kda8j3m9pq-ocaml-reason-3.3.3/bin/refmttype
shrinking /nix/store/8qn2jdpx0smfa0h9m7yds2kda8j3m9pq-ocaml-reason-3.3.3/bin/ocamlmerlin-reason
patching script interpreter paths in /nix/store/8qn2jdpx0smfa0h9m7yds2kda8j3m9pq-ocaml-reason-3.3.3
/nix/store/8qn2jdpx0smfa0h9m7yds2kda8j3m9pq-ocaml-reason-3.3.3/bin/.rtop-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/8qn2jdpx0smfa0h9m7yds2kda8j3m9pq-ocaml-reason-3.3.3/bin/rtop_init.ml: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/pw8699a7ssmkf9gl5z9hjs257iqfy0hi-ocaml-4.05.0/bin/ocaml"
checking for references to /build in /nix/store/8qn2jdpx0smfa0h9m7yds2kda8j3m9pq-ocaml-reason-3.3.3...
/nix/store/8qn2jdpx0smfa0h9m7yds2kda8j3m9pq-ocaml-reason-3.3.3
```
