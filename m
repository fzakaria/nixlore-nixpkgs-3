From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: enable structuredAttrs, fix unpatched shebang
Date: Thu, 24 Dec 2026 03:19:17 +0000
Message-ID: <598073.c8018865447@nixpkgs.nixlore.dev>
In-Reply-To: <598073@nixpkgs.nixlore.dev>
References: <598073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598073#issuecomment-8018865447
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, cherry-picked this and #590565 on top of each other.

/nix/store/q69dfvr7fkk6c87hf4bwmy1y1c09d1im-vm-test-run-borgbackup
/nix/store/0dxwjsczrhdxb25k4bmx3lpa75wp2w60-vm-test-run-systemd-initrd-network-ssh
/nix/store/il493km10qgn896y04kx58idshhywm3n-vm-test-run-openssh
/nix/store/xl3xfhz9x36n7j5jmnb62rg8dmwpdmd3-vm-test-run-openssh-jemalloc
/nix/store/vcgl8hkwvp6q528xwz08djkms15vxndh-vm-test-run-openssh-mimalloc
/nix/store/yaf1rs88xvb80ikqbkcrx2aiqglqjr7y-openssh-test-10.6p2
