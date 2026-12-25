From: "fakiolinho" <fakiolinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pq-doctor: init at 0.61.0
Date: Fri, 25 Dec 2026 08:21:06 +0000
Message-ID: <604279.c8060858481@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279#issuecomment-8060858481
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225082106.g0lp4HL2DtlRNemGrOneqTqjCd1uVdImg87blNdQqp8@z>

Updated to **0.58.0** with fresh source and cargo hashes. Verified with a clean Nix build in a `nixos/nix` container: build, check/test phase and `versionCheckHook` all passed (output `pq-doctor-0.58.0`). Upstream release CI for v0.58.0 also passed on Linux, macOS and Windows.
