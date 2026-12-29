From: "RCoeurjoly" <RCoeurjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torch-mlir: init at 0-unstable-2026-12-28
Date: Tue, 29 Dec 2026 16:23:10 +0000
Message-ID: <608658.c8192087722@nixpkgs.nixlore.dev>
In-Reply-To: <608658@nixpkgs.nixlore.dev>
References: <608658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608658#issuecomment-8192087722
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229162310.eSrnafFt0g4Nn5vquOuKZOfJy6aINT8U2BO9z_nLKEE@z>

> is this intended to be used as a cli tool, or as a python module? If the latter perhaps it should go in `python3Packages` so it gets built for both python versions

Both. `torch-mlir-opt` being the cli tool, and `torch_mlir` being the python module.

Is it possible to create the CLI tool and then put the python module in `python3Packages` in the same derivation? are there precedents for that?
