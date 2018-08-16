From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.6 -> 4.7.9
Date: Thu, 16 Aug 2018 08:16:07 +0000
Message-ID: <45090.c413463996@nixpkgs.nixlore.dev>
In-Reply-To: <45090@nixpkgs.nixlore.dev>
References: <45090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45090#issuecomment-413463996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45090&attempt_id=363e05e6-f6a7-4a5f-b947-df0174272541)

Attempted: tests.samba

Partial log (click to expand)
```
server: exit status 0
client: running command: sync
client: exit status 0
test script finished in 46.35s
cleaning up
killing server (pid 631)
killing client (pid 656)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/9ffy3k3j9hzzv40ks55gc5amwb99ffy2-vm-test-run-samba
```
