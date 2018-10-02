From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.4.0 -> 0.4.1
Date: Tue, 02 Oct 2018 07:56:22 +0000
Message-ID: <47643.c426183073@nixpkgs.nixlore.dev>
In-Reply-To: <47643@nixpkgs.nixlore.dev>
References: <47643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47643#issuecomment-426183073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47643&attempt_id=f9cdd631-0abc-40a1-9cf1-1e8985ffe39a)

Attempted: sit

Partial log (click to expand)
```

failures:
    record_should_sign_if_configured
    record_should_sign_if_instructed_cmdline

test result: FAILED. 13 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '-p sit --test command_record'
builder for '/nix/store/wmfk6sjdjkqczz40q3yp794k81bcssbx-sit-0.4.1.drv' failed with exit code 101
error: build of '/nix/store/wmfk6sjdjkqczz40q3yp794k81bcssbx-sit-0.4.1.drv' failed
```
