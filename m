From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nat port forwarding ranges
Date: Mon, 04 Dec 2017 09:27:06 +0000
Message-ID: <32212.r80777251@nixpkgs.nixlore.dev>
In-Reply-To: <32212@nixpkgs.nixlore.dev>
References: <32212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32212#pullrequestreview-80777251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
ftp_proxy=000-http://user:pass@default-host:port
0rsync_proxy=123-http://user:pass@http-host:port
https_proxy=000-http://user:pass@default-host:port
http_proxy=000-http://user:pass@default-host:port
no_proxy=131415-127.0.0.1,localhost,.localdomain
all_proxy=000-http://user:pass@default-host:port
ftp_proxy=000-http://user:pass@default-host:port
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-networking-proxy.drv-0/vde1.ctl': Directory not empty
/nix/store/47pw7jv47si4a5n8n52pccxynizmnwks-vm-test-run-networking-proxy
```
