From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.3.2 -> 0.4.0
Date: Tue, 12 Jun 2018 17:44:56 +0000
Message-ID: <41863.c396675343@nixpkgs.nixlore.dev>
In-Reply-To: <41863@nixpkgs.nixlore.dev>
References: <41863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41863#issuecomment-396675343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41863&attempt_id=7bbc2d10-2886-4de9-ae13-665b17606f1c)

Attempted: sit

Partial log (click to expand)
```

failures:
    record_should_sign_if_configured
    record_should_sign_if_instructed_cmdline

test result: FAILED. 13 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '-p sit --test command_record'
builder for '/nix/store/ffxx3d43f57iby8i0dzf87zp19ldn2z5-sit-0.4.0.drv' failed with exit code 101
error: build of '/nix/store/ffxx3d43f57iby8i0dzf87zp19ldn2z5-sit-0.4.0.drv' failed
```
