From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-compute-engine: fix build
Date: Mon, 24 Sep 2018 13:37:43 +0000
Message-ID: <47267.c423977221@nixpkgs.nixlore.dev>
In-Reply-To: <47267@nixpkgs.nixlore.dev>
References: <47267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47267#issuecomment-423977221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47267&attempt_id=8f62d52e-db9a-46d0-baba-3f3193b08c8b)

Attempted: python27Packages.google-compute-engine, python36Packages.google-compute-engine, google-compute-engine

Partial log (click to expand)
```
/nix/store/6nzajmz5g67l8wv6f7jdgzmlqh6azisg-google-compute-engine-20180510/bin/set_multiqueue: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/6nzajmz5g67l8wv6f7jdgzmlqh6azisg-google-compute-engine-20180510...
wrapping `/nix/store/6nzajmz5g67l8wv6f7jdgzmlqh6azisg-google-compute-engine-20180510/bin/google_accounts_daemon'...
wrapping `/nix/store/6nzajmz5g67l8wv6f7jdgzmlqh6azisg-google-compute-engine-20180510/bin/google_network_daemon'...
wrapping `/nix/store/6nzajmz5g67l8wv6f7jdgzmlqh6azisg-google-compute-engine-20180510/bin/google_metadata_script_runner'...
wrapping `/nix/store/6nzajmz5g67l8wv6f7jdgzmlqh6azisg-google-compute-engine-20180510/bin/google_instance_setup'...
wrapping `/nix/store/6nzajmz5g67l8wv6f7jdgzmlqh6azisg-google-compute-engine-20180510/bin/google_clock_skew_daemon'...
/nix/store/y0i8bbp5din1zb08hdk5lj9yrcfczzg0-google-compute-engine-20180510
/nix/store/6nzajmz5g67l8wv6f7jdgzmlqh6azisg-google-compute-engine-20180510
/nix/store/y0i8bbp5din1zb08hdk5lj9yrcfczzg0-google-compute-engine-20180510
```
