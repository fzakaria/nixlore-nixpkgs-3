From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix packages broken by python-dateutil bump
Date: Fri, 29 Jun 2018 22:35:20 +0000
Message-ID: <42782.c401490472@nixpkgs.nixlore.dev>
In-Reply-To: <42782@nixpkgs.nixlore.dev>
References: <42782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42782#issuecomment-401490472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42782&attempt_id=8a9fa9ad-cbbc-4ae5-92f4-19b14e63f528)

Attempted: tests.radicale

Partial log (click to expand)
```
radicale# [   24.777470] radicale[1579]: [7feb9d491700] DEBUG: Sanitized path: '/.web/'
radicale# [   24.778271] radicale[1579]: [7feb9d491700] INFO: Successful login: 'someuser'
radicale# [   24.779139] radicale[1579]: [7feb9d491700] INFO: GET response status for '/.web/' in 0.008 seconds: 200 OK
radicale: exit status 0
test script finished in 28.93s
cleaning up
killing radicale (pid 593)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/build/vde1.ctl': Directory not empty
/nix/store/zc5rxy0988ly41wm3hmsmk5w19xbp6kp-vm-test-run-radicale
```
