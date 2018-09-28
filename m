From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-sdk: 2.1.401 -> 2.1.402
Date: Fri, 28 Sep 2018 17:59:04 +0000
Message-ID: <47469.c425517737@nixpkgs.nixlore.dev>
In-Reply-To: <47469@nixpkgs.nixlore.dev>
References: <47469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47469#issuecomment-425517737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47469&attempt_id=c5064954-6295-423a-b4fd-54937e85b478)

Attempted: dotnet-sdk

Partial log (click to expand)
```
head: write error: Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
head: error writing 'standard output': Broken pipe
/nix/store/p6vc4s11a8cc3zgfvnvmi93ddyr1qapm-dotnet-sdk-2.1.402/sdk/2.1.402/FSharp/RunFsc.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/p6vc4s11a8cc3zgfvnvmi93ddyr1qapm-dotnet-sdk-2.1.402...
```
