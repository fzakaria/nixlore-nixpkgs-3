From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.31.0 -> 1.32.0
Date: Wed, 23 May 2018 01:29:53 +0000
Message-ID: <40943.c391191594@nixpkgs.nixlore.dev>
In-Reply-To: <40943@nixpkgs.nixlore.dev>
References: <40943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40943#issuecomment-391191594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40943&attempt_id=c23983ec-3471-4801-ae42-f74e6b74cd71)

Attempted: tests.nghttpx

Partial log (click to expand)
```
proxy# [   18.233192] nscd[759]: 759 monitoring directory `/etc` (2)
client: exit status 0
test script finished in 19.72s
cleaning up
killing webserver (pid 627)
killing proxy (pid 640)
killing client (pid 653)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/mdksx14y457y0g8d0d8gacijx32hk12p-vm-test-run-nghttpx
```
