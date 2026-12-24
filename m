From: "fakiolinho" <fakiolinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pq-doctor: init at 0.59.0
Date: Thu, 24 Dec 2026 22:32:24 +0000
Message-ID: <604279.c8048292702@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279#issuecomment-8048292702
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224223224.kScXY13AGMnZ1OUZ_YwYLGA8yroQv3l32UTJb6JSZZ0@z>

Updated to **0.56.0** with fresh source and cargo hashes. Verified with a clean Nix build in a `nixos/nix` container: build, check/test phase and `versionCheckHook` all passed (output `pq-doctor-0.56.0`). Upstream release CI for v0.56.0 also passed on Linux, macOS and Windows.
