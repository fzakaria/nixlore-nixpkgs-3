From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 11 Aug 2019 14:44:42 +0000
Message-ID: <66482.c520233839@nixpkgs.nixlore.dev>
In-Reply-To: <66482@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#issuecomment-520233839
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the systemd test seems to break at another subtest ("file system with x-initrd.mount is not unmounted"), but the `fq_codel` one succeeds.

I didn't yet test whether coredumps are available via `coredumpctl`.
