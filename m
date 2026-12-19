From: "fakiolinho" <fakiolinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pq-doctor: init at 0.61.0
Date: Sat, 19 Dec 2026 21:09:40 +0000
Message-ID: <604279.c7874755708@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279#issuecomment-7874755708
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219210940.cIDzWRKTsFCJ6bbX59rSMyzzZIsaY0LSgGshP2obK4c@z>

Updated `package.nix` to **0.24.0** with refreshed `hash` and `cargoHash`. Verified with `nix-build` on aarch64-linux: build, installPhase and versionCheckHook all pass and `pq-doctor --version` reports `0.24.0`.
