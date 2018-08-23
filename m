From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 2.1.9 -> 2.1.10
Date: Thu, 23 Aug 2018 17:12:37 +0000
Message-ID: <45504.c415497005@nixpkgs.nixlore.dev>
In-Reply-To: <45504@nixpkgs.nixlore.dev>
References: <45504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45504#issuecomment-415497005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45504&attempt_id=37cebad9-59c8-474d-9919-bba4165c2280)

Attempted: tests.radicale

Partial log (click to expand)
```
radicale# [   64.287301] radicale[1568]:  'REQUEST_METHOD': 'GET',
radicale# [   64.294662] radicale[1568]:  'SCRIPT_NAME': '',
radicale: exit status 0
radicale# [   64.299970] radicale[1568]:  'SERVER_NAME': 'localhost',
test script finished in 65.32s
cleaning up
killing radicale (pid 643)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/92g62lqdsrw5kixq37568km5xf55aj3z-vm-test-run-radicale
```
