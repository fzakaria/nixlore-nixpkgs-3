From: "fakiolinho" <fakiolinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pq-doctor: init at 0.61.0
Date: Thu, 24 Dec 2026 17:26:05 +0000
Message-ID: <604279.c8040999999@nixpkgs.nixlore.dev>
In-Reply-To: <604279@nixpkgs.nixlore.dev>
References: <604279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604279#issuecomment-8040999999
X-GitHub-Login: fakiolinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224172605.t00CB6vaRkquMLqApsP_qnSV8rolCUe5RD0ARdErN48@z>

Updated to 0.52.0 with a fresh source hash and cargoHash. Verified locally in an aarch64-linux Nix container: full cargo test suite passed, installPhase completed, and versionCheckHook confirmed `pq-doctor --version` reports 0.52.0.
