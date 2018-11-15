From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5-threadsafe: 1.10.3 -> 1.10.4
Date: Thu, 15 Nov 2018 15:46:34 +0000
Message-ID: <50100.c439086316@nixpkgs.nixlore.dev>
In-Reply-To: <50100@nixpkgs.nixlore.dev>
References: <50100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50100#issuecomment-439086316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50100&attempt_id=814cea46-75a9-4703-a7f5-6602cbf4fdf7)

Attempted: hdf5, hdf5-threadsafe

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/sb7vk5knwd2izby7cnynvxdhvv9g0caq-hdf5-1.10.4
/nix/store/sb7vk5knwd2izby7cnynvxdhvv9g0caq-hdf5-1.10.4/share/hdf5_examples/run-all-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/ld63nn7dfm03ky5sklsndh9cggi97q7a-bash-4.4-p23/bin/sh"
/nix/store/sb7vk5knwd2izby7cnynvxdhvv9g0caq-hdf5-1.10.4/share/hdf5_examples/hl/run-hl-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/ld63nn7dfm03ky5sklsndh9cggi97q7a-bash-4.4-p23/bin/sh"
/nix/store/sb7vk5knwd2izby7cnynvxdhvv9g0caq-hdf5-1.10.4/share/hdf5_examples/hl/c/run-hlc-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/ld63nn7dfm03ky5sklsndh9cggi97q7a-bash-4.4-p23/bin/sh"
/nix/store/sb7vk5knwd2izby7cnynvxdhvv9g0caq-hdf5-1.10.4/share/hdf5_examples/c/run-c-ex.sh: interpreter directive changed from " /bin/sh" to "/nix/store/ld63nn7dfm03ky5sklsndh9cggi97q7a-bash-4.4-p23/bin/sh"
/nix/store/sb7vk5knwd2izby7cnynvxdhvv9g0caq-hdf5-1.10.4/bin/h5redeploy: interpreter directive changed from " /bin/sh" to "/nix/store/ld63nn7dfm03ky5sklsndh9cggi97q7a-bash-4.4-p23/bin/sh"
/nix/store/sb7vk5knwd2izby7cnynvxdhvv9g0caq-hdf5-1.10.4/bin/h5cc: interpreter directive changed from " /bin/sh" to "/nix/store/ld63nn7dfm03ky5sklsndh9cggi97q7a-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sb7vk5knwd2izby7cnynvxdhvv9g0caq-hdf5-1.10.4...
/nix/store/sb7vk5knwd2izby7cnynvxdhvv9g0caq-hdf5-1.10.4
/nix/store/smhd0pja5k56xcv2ja1hnbxz8y0isn79-hdf5-1.10.4
```
