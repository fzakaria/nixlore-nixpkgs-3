From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] torch-mlir: init at unstable-2026-02-12
Date: Wed, 25 Feb 2026 23:34:26 +0000
Message-ID: <490242.c3962902935@nixpkgs.nixlore.dev>
In-Reply-To: <490242@nixpkgs.nixlore.dev>
References: <490242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490242#issuecomment-3962902935
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260225233426.McZpyjN9jx0muqHmiCmZawtV0MuZpvlFmNBY6sUXsEk@z>

Also add passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
