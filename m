From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests: add initrd-network-ssh test
Date: Mon, 18 Sep 2017 13:30:34 +0000
Message-ID: <29528.c330221178@nixpkgs.nixlore.dev>
In-Reply-To: <29528@nixpkgs.nixlore.dev>
References: <29528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29528#issuecomment-330221178
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also have to add the test do `nixos/release.nix` so it gets picked up by hydra.
