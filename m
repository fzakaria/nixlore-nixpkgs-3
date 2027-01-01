From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: whisper-cpp
Date: Fri, 01 Jan 2027 07:00:43 +0000
Message-ID: <544635.c8275463173@nixpkgs.nixlore.dev>
In-Reply-To: <544635@nixpkgs.nixlore.dev>
References: <544635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544635#issuecomment-8275463173
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified `whisper-cpp` 1.9.5 is currently green on Hydra (`whisper-cpp.aarch64-darwin`, build [359090656](https://hydra.nixos.org/build/359090656)) and builds/links `libwhisper.coreml.dylib` locally on `aarch64-darwin` with `nix-build --check`.

Closing as already fixed by #536365 — feel free to reopen if this still reproduces on current `nixpkgs-unstable`.
