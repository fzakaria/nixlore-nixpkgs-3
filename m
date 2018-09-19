From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Wed, 19 Sep 2018 22:16:48 +0000
Message-ID: <45708.c422977142@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-422977142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45708&attempt_id=eb824b1e-5801-4418-92d4-1c532f4fcd66)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wf5lm9mvr8mdgdrzrfdkns6rv0k7akp3-boehm-gc-7.6.8-dev
patching script interpreter paths in /nix/store/wf5lm9mvr8mdgdrzrfdkns6rv0k7akp3-boehm-gc-7.6.8-dev
checking for references to /build in /nix/store/wf5lm9mvr8mdgdrzrfdkns6rv0k7akp3-boehm-gc-7.6.8-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2ig89s5rnvd7ns3j81pcsxxfpza1l4hf-boehm-gc-7.6.8-doc
patching script interpreter paths in /nix/store/2ig89s5rnvd7ns3j81pcsxxfpza1l4hf-boehm-gc-7.6.8-doc
checking for references to /build in /nix/store/2ig89s5rnvd7ns3j81pcsxxfpza1l4hf-boehm-gc-7.6.8-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/dagxhk874q06hyz9afbrdnjxa0jfs6g9-boehm-gc-7.6.8-debug
patching script interpreter paths in /nix/store/dagxhk874q06hyz9afbrdnjxa0jfs6g9-boehm-gc-7.6.8-debug
checking for references to /build in /nix/store/dagxhk874q06hyz9afbrdnjxa0jfs6g9-boehm-gc-7.6.8-debug...
/nix/store/sd52f1mir172fcf9q86q1q10nba0mba5-boehm-gc-7.6.8
```
