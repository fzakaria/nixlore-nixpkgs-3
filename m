From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add aliases sub-option for virtual hosts
Date: Mon, 24 Sep 2018 09:11:56 +0000
Message-ID: <47224.c423915503@nixpkgs.nixlore.dev>
In-Reply-To: <47224@nixpkgs.nixlore.dev>
References: <47224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47224#issuecomment-423915503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47224&attempt_id=a62beb4b-4ec2-4546-80d3-81e8f88c85f7)

Attempted: tests.tomcat

Partial log (click to expand)
```
server: exit status 0
client: running command: sync
client: exit status 0
test script finished in 31.45s
cleaning up
killing server (pid 597)
killing client (pid 609)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/bv3ccfy8jmrqmjl5n286hnprf631672a-vm-test-run-tomcat
```
