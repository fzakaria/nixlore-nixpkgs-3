From: "fakiolinho" <fakiolinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pq-doctor: init at 0.59.0
Date: Thu, 24 Dec 2026 23:39:36 +0000
Message-ID: <604279.c8049752235@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279#issuecomment-8049752235
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224233936.f8ecrekaJnxDURngFG3LrWmK0Rf2rksG_co9PBvOFEg@z>

Updated to **0.57.0** with fresh source and cargo hashes. Verified with a clean Nix build in a `nixos/nix` container: build, check/test phase and `versionCheckHook` all passed (output `pq-doctor-0.57.0`). Upstream release CI for v0.57.0 also passed on Linux, macOS and Windows.
