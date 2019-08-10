From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 6.0.8 -> 6.0.10
Date: Sat, 10 Aug 2019 12:10:42 +0000
Message-ID: <66405.c520144081@nixpkgs.nixlore.dev>
In-Reply-To: <66405@nixpkgs.nixlore.dev>
References: <66405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66405#issuecomment-520144081
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the tests still seem to fail when enabling uart:

[p2qjm5ncv6n0zw0gv7fk2fjiglj0qmvz-vm-test-run-virtualbox-systemd-detect-virt.drv.log](https://github.com/NixOS/nixpkgs/files/3488808/p2qjm5ncv6n0zw0gv7fk2fjiglj0qmvz-vm-test-run-virtualbox-systemd-detect-virt.drv.log)
[b2vx4dhb8rvgmqy0yns1gl6v9blpl9zh-vm-test-run-virtualbox-simple-gui.drv.log](https://github.com/NixOS/nixpkgs/files/3488809/b2vx4dhb8rvgmqy0yns1gl6v9blpl9zh-vm-test-run-virtualbox-simple-gui.drv.log)
[9j9sfd3cak25zzzhsxx61l08r045k1dx-vm-test-run-virtualbox-net-hostonlyif.drv.log](https://github.com/NixOS/nixpkgs/files/3488810/9j9sfd3cak25zzzhsxx61l08r045k1dx-vm-test-run-virtualbox-net-hostonlyif.drv.log)
[872ix9w0vg7izkm0ni6gsg15jdb8imjm-vm-test-run-virtualbox-simple-cli.drv.log](https://github.com/NixOS/nixpkgs/files/3488811/872ix9w0vg7izkm0ni6gsg15jdb8imjm-vm-test-run-virtualbox-simple-cli.drv.log)

@ambrop72, any idea?
