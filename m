From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: init at 1.10.45
Date: Sat, 07 Jul 2018 15:15:35 +0000
Message-ID: <43142.c403222528@nixpkgs.nixlore.dev>
In-Reply-To: <43142@nixpkgs.nixlore.dev>
References: <43142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43142#issuecomment-403222528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43142&attempt_id=73d11668-4008-460f-8403-f1a5388aae6e)

Attempted: super-productivity

Partial log (click to expand)
```

trying https://github.com/johannesjo/super-productivity/releases/download/1.10.45/superProductivity_1.10.45_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download superProductivity_1.10.45_amd64.deb from any mirror
builder for '/nix/store/4lm8lrzlg9dvkk51p7q5lqq14xkac9pz-superProductivity_1.10.45_amd64.deb.drv' failed with exit code 1
cannot build derivation '/nix/store/skyvm4mk60cmgwffx7svi084py122jni-super-productivity-1.10.45.drv': 1 dependencies couldn't be built
error: build of '/nix/store/skyvm4mk60cmgwffx7svi084py122jni-super-productivity-1.10.45.drv' failed
```
