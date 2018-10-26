From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gusb:_0.2.11_=E2=86=92_0.3.0?=
Date: Fri, 26 Oct 2018 19:54:01 +0000
Message-ID: <49183.c433524860@nixpkgs.nixlore.dev>
In-Reply-To: <49183@nixpkgs.nixlore.dev>
References: <49183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49183#issuecomment-433524860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49183&attempt_id=a9a57121-26eb-4458-b305-7d582afc3727)

Attempted: gusb, hwdata

Partial log (click to expand)
```
--- stdout ---
/gusb/context:
--- stderr ---
**
libgusb:ERROR:../gusb/gusb-self-test.c:97:gusb_context_func: assertion failed (array->len > 0): (0 > 0)
-------

Full log written to /build/libgusb-0.3.0/build/meson-logs/testlog.txt
builder for '/nix/store/693c227k4rc3pnc9b6wzq3296w1l4fk5-gusb-0.3.0.drv' failed with exit code 1
error: build of '/nix/store/693c227k4rc3pnc9b6wzq3296w1l4fk5-gusb-0.3.0.drv' failed
```
