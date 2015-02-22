From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: remove broken default 'config'
Date: Sun, 22 Feb 2015 12:19:53 +0000
Message-ID: <6512.c75432892@nixpkgs.nixlore.dev>
In-Reply-To: <6512@nixpkgs.nixlore.dev>
References: <6512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6512#issuecomment-75432892
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
warning: the following units failed: haproxy.service

● haproxy.service - HAProxy
   Loaded: loaded (/nix/store/nqfgq564lhiqq79as0ajj35p8q3mm551-unit-haproxy.service/haproxy.service)
   Active: failed (Result: exit-code) since Sun 2015-02-22 13:19:25 CET; 22ms ago
  Process: 21698 ExecStartPre=/nix/store/d4xbznirb1nyni66lf3c7yh2rvq639cy-haproxy-1.4.25/sbin/haproxy -c -q -f /nix/store/nf290dvw0g56iv1m9f5qhf0jc0p59p5b-haproxy.conf (code=exited, status=1/FAILURE)

Feb 22 13:19:25 mini systemd[1]: Starting HAProxy...
Feb 22 13:19:25 mini systemd[1]: haproxy.service: control process exited, code=exited status=1
Feb 22 13:19:25 mini systemd[1]: Failed to start HAProxy.
Feb 22 13:19:25 mini systemd[1]: Unit haproxy.service entered failed state.
Feb 22 13:19:25 mini systemd[1]: haproxy.service failed.
Feb 22 13:19:25 mini haproxy[21698]: [ALERT] 052/131925 (21698) : config : no <listen> line. Nothing to do !
Feb 22 13:19:25 mini haproxy[21698]: [ALERT] 052/131925 (21698) : Fatal errors found in configuration.
warning: error(s) occured while switching to the new configuration
```
