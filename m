From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: 4.0.3 -> 4.1.0
Date: Mon, 20 Jan 2020 08:47:41 +0000
Message-ID: <78056.c576169703@nixpkgs.nixlore.dev>
In-Reply-To: <78056@nixpkgs.nixlore.dev>
References: <78056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78056#issuecomment-576169703
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After shutting down the wireguard interface:
```
INFO Resolving IP address of frosch.local
WARNING Exception occurred:
Traceback (most recent call last):
  File "/nix/store/lv8x1rbfk72686y7701pq8iwvflvp8bb-esphome-1.14.3/lib/python3.7/site-packages/esphome/zeroconf.py", line 757, in send
    bytes_sent = s.sendto(packet, 0, (_MDNS_ADDR, _MDNS_PORT))
OSError: [Errno 101] Network is unreachable
INFO  -> 192.168.0.119
INFO Uploading frosch/.pioenvs/frosch/firmware.bin (410656 bytes)
Uploading: [============================================================] 100% Done...

INFO Waiting for result...
INFO OTA successful
INFO Successfully uploaded program.
```
Awesome!
