From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breakpointHook: add for debugging failing builds
Date: Thu, 25 Oct 2018 09:33:22 +0000
Message-ID: <42371.c432982317@nixpkgs.nixlore.dev>
In-Reply-To: <42371@nixpkgs.nixlore.dev>
References: <42371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42371#issuecomment-432982317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42371&attempt_id=0eacdcd8-0d52-4149-b253-4e8cb432e255)

Attempted: breakpointHook, cntr

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/nl1wm051hy4kikvnvaf66fxr2zxmkcbx-hook.drv
building '/nix/store/nl1wm051hy4kikvnvaf66fxr2zxmkcbx-hook.drv'...
/nix/store/m8w9695shjg1zbh0frzyy5191f5fvr07-hook
/nix/store/xq1kqmcc4k24ng69j42svk4r22rjgd7a-cntr-1.2.0
```
