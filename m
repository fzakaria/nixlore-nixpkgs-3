From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.7.6 -> 4.7.9
Date: Thu, 16 Aug 2018 07:38:35 +0000
Message-ID: <45091.c413454691@nixpkgs.nixlore.dev>
In-Reply-To: <45091@nixpkgs.nixlore.dev>
References: <45091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45091#issuecomment-413454691
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45091&attempt_id=4a9ca73a-0676-40d5-9847-45f1dc833e13)

Attempted: tests.samba

Partial log (click to expand)
```
server: exit status 0
client: running command: sync
client: exit status 0
test script finished in 18.63s
cleaning up
killing server (pid 596)
killing client (pid 613)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/932wlwkhhv1fclm1hcqr820s0fjv22xc-vm-test-run-samba
```
