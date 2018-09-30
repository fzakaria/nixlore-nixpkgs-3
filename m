From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperfine: 1.1.0 -> 1.3.0
Date: Sun, 30 Sep 2018 01:05:54 +0000
Message-ID: <47521.c425685556@nixpkgs.nixlore.dev>
In-Reply-To: <47521@nixpkgs.nixlore.dev>
References: <47521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47521#issuecomment-425685556
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed on Ubuntu with error below. Works fine on NixOS:
```
...
  Compiling unreachable v1.0.0
   Compiling regex-syntax v0.6.2
   Compiling regex-syntax v0.5.6
error: failed to run custom build command for `num-traits v0.2.6`                                                  
could not execute process `/run/nix/nix-build-hyperfine-1.3.0.drv-0/source/target/release/build/num-traits-0bcee0243813104a/build-script-build` (never executed)
warning: build failed, waiting for other jobs to finish...    
```
