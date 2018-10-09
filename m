From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: init at 1.3.0
Date: Tue, 09 Oct 2018 19:59:03 +0000
Message-ID: <47836.c428330016@nixpkgs.nixlore.dev>
In-Reply-To: <47836@nixpkgs.nixlore.dev>
References: <47836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47836#issuecomment-428330016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47836&attempt_id=b48724a2-a805-42e4-bfbf-edaebae4a068)

Attempted: cpplint

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/9xrjq0rxsvhg3rr8377l2853kc0rpj71-cpplint-1.3.0
checking for references to /build in /nix/store/9xrjq0rxsvhg3rr8377l2853kc0rpj71-cpplint-1.3.0...
wrapping `/nix/store/9xrjq0rxsvhg3rr8377l2853kc0rpj71-cpplint-1.3.0/bin/cpplint'...
running install tests
.......................................................................................................................................................................................
----------------------------------------------------------------------
Ran 183 tests in 1.459s

OK
/nix/store/9xrjq0rxsvhg3rr8377l2853kc0rpj71-cpplint-1.3.0
```
