From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: expose chromium executablePath
Date: Sun, 20 Dec 2026 03:48:40 +0000
Message-ID: <600899.c7879988765@nixpkgs.nixlore.dev>
In-Reply-To: <600899@nixpkgs.nixlore.dev>
References: <600899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600899#issuecomment-7879988765
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage any chance you can take a look? The PR only modifies chromium.nix to add passthru.executablePath, so no derivation hashes or outputs changed - resulting in 0 impacted packages to build.
