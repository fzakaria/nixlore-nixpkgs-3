From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t: 2.9.0 -> 3.1.0
Date: Thu, 22 Mar 2018 21:23:42 +0000
Message-ID: <37659.c375462123@nixpkgs.nixlore.dev>
In-Reply-To: <37659@nixpkgs.nixlore.dev>
References: <37659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37659#issuecomment-375462123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37659&attempt_id=b402a68a-7d57-41fb-afbd-6b4c7279bcd5)

Attempted: t

Partial log (click to expand)
```
Successfully installed t-3.1.0
1 gem installed
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6x3k78jsfgwmz11v1ic9sdqk903kkjb4-ruby2.4.3-t-3.1.0
patching script interpreter paths in /nix/store/6x3k78jsfgwmz11v1ic9sdqk903kkjb4-ruby2.4.3-t-3.1.0
/nix/store/6x3k78jsfgwmz11v1ic9sdqk903kkjb4-ruby2.4.3-t-3.1.0/lib/ruby/gems/2.4.0/gems/t-3.1.0/bin/t: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/lr0p29y4gsy9n59cdqspybfbld76bqxv-ruby-2.4.3/bin/ruby"
checking for references to /build in /nix/store/6x3k78jsfgwmz11v1ic9sdqk903kkjb4-ruby2.4.3-t-3.1.0...
building '/nix/store/2jifzq5yxbnv9dhs59q6dalg0zq6z0d1-t-3.1.0.drv'...
created 83 symlinks in user environment
/nix/store/6y6iwlcy0p2zzfpmnc4jvqx3ncmbkrcn-t-3.1.0
```
