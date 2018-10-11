From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpplint: init at 1.3.0
Date: Thu, 11 Oct 2018 20:12:41 +0000
Message-ID: <47836.c429101650@nixpkgs.nixlore.dev>
In-Reply-To: <47836@nixpkgs.nixlore.dev>
References: <47836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47836#issuecomment-429101650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47836&attempt_id=2920edb9-4d9d-4518-9c15-04e8f03accd1)

Attempted: cpplint

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/9xrjq0rxsvhg3rr8377l2853kc0rpj71-cpplint-1.3.0
checking for references to /build in /nix/store/9xrjq0rxsvhg3rr8377l2853kc0rpj71-cpplint-1.3.0...
wrapping `/nix/store/9xrjq0rxsvhg3rr8377l2853kc0rpj71-cpplint-1.3.0/bin/cpplint'...
running install tests
.......................................................................................................................................................................................
----------------------------------------------------------------------
Ran 183 tests in 1.449s

OK
/nix/store/9xrjq0rxsvhg3rr8377l2853kc0rpj71-cpplint-1.3.0
```
