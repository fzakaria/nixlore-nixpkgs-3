From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: ensure sshd works with alternative allocators
Date: Thu, 24 Dec 2026 03:21:27 +0000
Message-ID: <590565.c8018918647@nixpkgs.nixlore.dev>
In-Reply-To: <590565@nixpkgs.nixlore.dev>
References: <590565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590565#issuecomment-8018918647
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked this and #598073 on top of each other, LGTM.

/nix/store/q69dfvr7fkk6c87hf4bwmy1y1c09d1im-vm-test-run-borgbackup
/nix/store/0dxwjsczrhdxb25k4bmx3lpa75wp2w60-vm-test-run-systemd-initrd-network-ssh
/nix/store/il493km10qgn896y04kx58idshhywm3n-vm-test-run-openssh
/nix/store/xl3xfhz9x36n7j5jmnb62rg8dmwpdmd3-vm-test-run-openssh-jemalloc
/nix/store/vcgl8hkwvp6q528xwz08djkms15vxndh-vm-test-run-openssh-mimalloc
/nix/store/yaf1rs88xvb80ikqbkcrx2aiqglqjr7y-openssh-test-10.6p2
