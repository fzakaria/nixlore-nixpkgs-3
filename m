From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoPatchelfHook: do not patch statically linked files
Date: Sun, 23 Sep 2018 19:17:30 +0000
Message-ID: <47222.c423840583@nixpkgs.nixlore.dev>
In-Reply-To: <47222@nixpkgs.nixlore.dev>
References: <47222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47222#issuecomment-423840583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47222&attempt_id=227513d4-266f-4851-bd91-9d573c005902)

Attempted: autoPatchelfHook

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/hi8nybl5zvn69f4qgfjxrlay311ff4ry-auto-patchelf-hook.drv
building '/nix/store/hi8nybl5zvn69f4qgfjxrlay311ff4ry-auto-patchelf-hook.drv'...
/nix/store/rmkcnyzfcgmf040h935w192cncvs222q-auto-patchelf-hook
```
