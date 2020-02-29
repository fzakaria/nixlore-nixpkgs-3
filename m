From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Sat, 29 Feb 2020 03:22:56 +0000
Message-ID: <80262.c592841215@nixpkgs.nixlore.dev>
In-Reply-To: <80262@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#issuecomment-592841215
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I just built `vector` successfully on this branch, so I suspect your detected regression on staging was either a build flake (OOM killer maybe?) or has been addressed by another merge to staging.
