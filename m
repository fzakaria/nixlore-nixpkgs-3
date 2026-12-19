From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnet-stage0-sdk (`aarch64-linux`)
Date: Sat, 19 Dec 2026 22:14:13 +0000
Message-ID: <603842.c7875654726@nixpkgs.nixlore.dev>
In-Reply-To: <603842@nixpkgs.nixlore.dev>
References: <603842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603842#issuecomment-7875654726
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this on native `aarch64-linux` with `--keep-failed` and checks for missing artifacts. Unfortunately, I couldn't reproduce it. Both `dotnet-stage0-vmr` and `dotnet-stage0-sdk` built successfully.
