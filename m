From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: add NixOS tests
Date: Wed, 04 Jul 2018 16:09:59 +0000
Message-ID: <42118.c402518728@nixpkgs.nixlore.dev>
In-Reply-To: <42118@nixpkgs.nixlore.dev>
References: <42118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42118#issuecomment-402518728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42118&attempt_id=b4083e87-c9bd-41c8-a15c-61073afc3063)

Attempted: tests.mpd

Partial log (click to expand)
```
serverPulseAudio: running command: sync
serverPulseAudio: exit status 0
test script finished in 113.48s
cleaning up
killing client (pid 666)
killing serverALSA (pid 593)
killing serverPulseAudio (pid 617)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/awsppzj9a3n4k9nawqsql5nzihvlq596-vm-test-run-mpd
```
