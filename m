From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: allow configuration of net frontend and backend
Date: Mon, 22 Jul 2019 04:15:42 +0000
Message-ID: <65212.c513633809@nixpkgs.nixlore.dev>
In-Reply-To: <65212@nixpkgs.nixlore.dev>
References: <65212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65212#issuecomment-513633809
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build nixos/release.nix -A tests.bittorrent.x86_64-linux`

this is one of the tests that involves multiple network devices in qemu, to setup a full router with upnp, and then test torrents going thru it

the test fails on my end, on rev `771985dd3091fdd216060ec154b8094ac31a497b`
cause not clear yet
