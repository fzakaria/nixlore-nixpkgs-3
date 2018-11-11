From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix meta.tests system
Date: Sun, 11 Nov 2018 15:18:30 +0000
Message-ID: <50233.c437678904@nixpkgs.nixlore.dev>
In-Reply-To: <50233@nixpkgs.nixlore.dev>
References: <50233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50233#issuecomment-437678904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50233&attempt_id=b3715b70-6744-43a8-a912-f065d75362ee)

Attempted: opensmtpd.tests

Partial log (click to expand)
```
smtp1: running command: sync
smtp1: exit status 0
test script finished in 111.09s
cleaning up
killing client (pid 631)
killing smtp2 (pid 643)
killing smtp1 (pid 657)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/drz0xhw9pw7hyb7qqqxz2appcpdnlyqk-vm-test-run-opensmtpd
```
