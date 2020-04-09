From: "CloudArtAdmins" <CloudArtAdmins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 0.4.5 -> 0.5.10
Date: Thu, 09 Apr 2020 04:15:40 +0000
Message-ID: <84770.c611318288@nixpkgs.nixlore.dev>
In-Reply-To: <84770@nixpkgs.nixlore.dev>
References: <84770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84770#issuecomment-611318288
X-GitHub-Login: CloudArtAdmins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one didn't work for me.
error:
```
builder for '/nix/store/zl9q5z3rpan48lcz7ad4d9msa3mhrd68-just-0.5.10.drv' failed with exit code 101; last 10 log lines:
  thread 'flag' panicked at 'Box<Any>', test-utilities/src/lib.rs:14:5
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  
  
  failures:
      flag
  
  test result: FAILED. 0 passed; 1 failed; 2 ignored; 0 measured; 0 filtered out
  
  error: test failed, to rerun pass '--test shell'
cannot build derivation '/nix/store/ms8218lg0lwzdh4d5vk1i2mbwbjkm1aq-env.drv': 1 dependencies couldn't be built
```
