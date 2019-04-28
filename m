From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] service-wrapper: 16.04.0 -> 19.04
Date: Sun, 28 Apr 2019 16:42:05 +0000
Message-ID: <60379.c487395277@nixpkgs.nixlore.dev>
In-Reply-To: <60379@nixpkgs.nixlore.dev>
References: <60379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60379#issuecomment-487395277
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ ./result/bin/service --version
service ver. 19-04

 ./result/bin/service --status-all
UNIT                                                                                     LOAD   ACTIVE SUB       DESCRIPTION        
sys-devices-pci0000:00-0000:00:03.0-virtio0-net-enp0s3.device                            loaded active plugged   Virtio network device 

$ ./result/bin/service nscd status
● nscd.service - Name Service Cache Daemon
   Loaded: loaded (/nix/store/bxj40xzpmki04jqbxlyigz33j1vfgzpl-unit-nscd.service/nscd.service; enabled; vendor preset: enabled)
   Active: active (running) since
```
