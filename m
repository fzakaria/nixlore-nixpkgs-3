From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakcs: 1.14.0 -> 2.0.2
Date: Thu, 02 Aug 2018 14:14:11 +0000
Message-ID: <43971.c409941112@nixpkgs.nixlore.dev>
In-Reply-To: <43971@nixpkgs.nixlore.dev>
References: <43971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43971#issuecomment-409941112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43971&attempt_id=0adc78f5-774f-4c94-9813-c156d94d78e1)

Attempted: pakcs

Partial log (click to expand)
```
/nix/store/1rvz5lvv89g03n2wm2krndgcpfyyg9l3-pakcs-2.0.2/pakcs/src/pakcs: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1rvz5lvv89g03n2wm2krndgcpfyyg9l3-pakcs-2.0.2/pakcs/bin/cleancurry: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1rvz5lvv89g03n2wm2krndgcpfyyg9l3-pakcs-2.0.2/pakcs/bin/pakcs-makecgi: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1rvz5lvv89g03n2wm2krndgcpfyyg9l3-pakcs-2.0.2/pakcs/bin/.pakcs-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1rvz5lvv89g03n2wm2krndgcpfyyg9l3-pakcs-2.0.2/pakcs/bin/pakcs-fcypp: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1rvz5lvv89g03n2wm2krndgcpfyyg9l3-pakcs-2.0.2/pakcs/testsuite/test.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1rvz5lvv89g03n2wm2krndgcpfyyg9l3-pakcs-2.0.2/pakcs/examples/test.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/1rvz5lvv89g03n2wm2krndgcpfyyg9l3-pakcs-2.0.2/pakcs/tools/Peval/peval: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1rvz5lvv89g03n2wm2krndgcpfyyg9l3-pakcs-2.0.2...
/nix/store/1rvz5lvv89g03n2wm2krndgcpfyyg9l3-pakcs-2.0.2
```
