From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 01:25:35 +0000
Message-ID: <51091.c441862662@nixpkgs.nixlore.dev>
In-Reply-To: <51091@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#issuecomment-441862662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51091&attempt_id=5cfe78ce-cf70-4127-bb54-8dd96875576c)

Attempted: nixosTests.elk, nixosTests.owncloud

Partial log (click to expand)
```
web: running command: sync
web: exit status 0
test script finished in 44.22s
cleaning up
killing web (pid 597)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/g4rr2fph3lh5x4lzg55vwrji09v9zl5k-vm-test-run-ELK-5
/nix/store/xmdaip40pws1n0rdrsacj7b9fi8h43rz-vm-test-run-ELK-6
/nix/store/ci6sd54wfa1x1yrdcdhcwbkjxhbn6d2j-vm-test-run-owncloud
```
