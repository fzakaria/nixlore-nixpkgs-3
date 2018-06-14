From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skydive: init at 0.17.0
Date: Thu, 14 Jun 2018 14:17:17 +0000
Message-ID: <42010.c397312173@nixpkgs.nixlore.dev>
In-Reply-To: <42010@nixpkgs.nixlore.dev>
References: <42010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42010#issuecomment-397312173
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42010&attempt_id=b8352837-f5bf-4d95-acfc-2e828b9037a6)

Attempted: skydive

Partial log (click to expand)
```
github.com/spf13/afero/sftp
github.com/spf13/afero
github.com/skydive-project/skydive/storage/orientdb
github.com/google/gopacket/pcap
github.com/google/gopacket/pcapgo
github.com/coreos/etcd/client
github.com/xordataexchange/crypt/backend/etcd
github.com/xordataexchange/crypt/config
builder for '/nix/store/yad8nyj00n6bjij5hmhs4wf9nyryq4pl-skydive-0.17.0.drv' failed with exit code 26
error: build of '/nix/store/yad8nyj00n6bjij5hmhs4wf9nyryq4pl-skydive-0.17.0.drv' failed
```
