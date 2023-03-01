From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove duplicate references in all-packages.nix
Date: Wed, 01 Mar 2023 15:00:48 +0000
Message-ID: <39840.c1450293954@nixpkgs.nixlore.dev>
In-Reply-To: <39840@nixpkgs.nixlore.dev>
References: <39840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39840#issuecomment-1450293954
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Almost always an override is preferred to running callPackages multiple times

this is not true as it, for example, breaks replacing a package with its nox version via a overlay.
