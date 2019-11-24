From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add systemd analyze test
Date: Sun, 24 Nov 2019 19:39:04 +0000
Message-ID: <74066.rc349942301@nixpkgs.nixlore.dev>
In-Reply-To: <74066.patch.e36545406679@nixpkgs.nixlore.dev>
References: <74066@nixpkgs.nixlore.dev> <74066.patch.e36545406679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74066#discussion_r349942301
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -260,6 +260,7 @@ in
>    syncthing-init = handleTest ./syncthing-init.nix {};
>    syncthing-relay = handleTest ./syncthing-relay.nix {};
>    systemd = handleTest ./systemd.nix {};
> +  systemd-analyze = handleTest ./systemd-analyze.nix {};

It'd be nice if we could split this into a separate PR, but fine to keep it around for now until the test driver additions are done.
