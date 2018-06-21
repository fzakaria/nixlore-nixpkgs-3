From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Switch to schedutil governor
Date: Thu, 21 Jun 2018 15:53:12 +0000
Message-ID: <42330.c399152771@nixpkgs.nixlore.dev>
In-Reply-To: <42330@nixpkgs.nixlore.dev>
References: <42330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42330#issuecomment-399152771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42330&attempt_id=d1ae3922-06ee-437a-907f-d33ab1643f5f)

Attempted: linux

Partial log (click to expand)
```
  CC [M]  drivers/usb/host/isp1362-hcd.o
  CC [M]  drivers/staging/lustre/lustre/llite/vvp_dev.o
  CC [M]  drivers/staging/lustre/lustre/lmv/lmv_intent.o
  CC [M]  drivers/scsi/esp_scsi.o
  CC [M]  drivers/usb/host/ohci-hcd.o
  CC [M]  drivers/staging/lustre/lustre/llite/vvp_page.o
  CC [M]  drivers/staging/lustre/lustre/lmv/lmv_fld.o
  CC [M]  drivers/scsi/am53c974.o
building of '/nix/store/vsiillchn2k6di0nnrwaazp226pg2pw9-linux-4.14.51.drv' timed out after 1800 seconds
error: build of '/nix/store/vsiillchn2k6di0nnrwaazp226pg2pw9-linux-4.14.51.drv' failed
```
