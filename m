From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add simple dockerTools test
Date: Wed, 14 Feb 2018 05:27:22 +0000
Message-ID: <34952.rc168079921@nixpkgs.nixlore.dev>
In-Reply-To: <34952.rc168079873@nixpkgs.nixlore.dev>
References: <34952@nixpkgs.nixlore.dev> <34952.rc168079873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34952#discussion_r168079921
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -244,6 +244,7 @@ in rec {
>    tests.containers-macvlans = callTest tests/containers-macvlans.nix {};
>    tests.couchdb = callTest tests/couchdb.nix {};
>    tests.docker = callTestOnTheseSystems ["x86_64-linux"] tests/docker.nix {};
> +  tests.docker-tools = callTest tests/docker-tools.nix {};

To save on testing resources?
