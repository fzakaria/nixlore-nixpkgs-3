From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedtest-cli: move to pythonPackages, add to home-assistant
Date: Wed, 17 Oct 2018 15:11:46 +0000
Message-ID: <48596.c430668538@nixpkgs.nixlore.dev>
In-Reply-To: <48596@nixpkgs.nixlore.dev>
References: <48596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48596#issuecomment-430668538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48596&attempt_id=8d420d5f-a554-44fd-9043-ceb8802475d1)

Attempted: home-assistant, speedtest-cli

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2/lib  /nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2/bin
patching script interpreter paths in /nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2
checking for references to /build in /nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2...
wrapping `/nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2/bin/speedtest'...
wrapping `/nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2/bin/speedtest-cli'...
copying path '/nix/store/zx0kibmjfhralyx5015asm8s9ynha29a-python3.6-aiohttp-cors-0.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9gq556bbjsif5kwfiir9gxj993wnkak6-homeassistant-0.77.3' from 'https://cache.nixos.org'...
/nix/store/9gq556bbjsif5kwfiir9gxj993wnkak6-homeassistant-0.77.3
/nix/store/k8v004cf6bx748q0q2nadqvvg7q14qcy-python3.6-speedtest-cli-2.0.2
```
