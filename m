From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-applet-workspace-icons: add --no-deps to justFlags
Date: Mon, 14 Dec 2026 19:19:04 +0000
Message-ID: <602433.patch.f303bdea3330@nixpkgs.nixlore.dev>
In-Reply-To: <602433@nixpkgs.nixlore.dev>
References: <602433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602433/commits/f303bdea3330a01e934bea80cea71b088d800293
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `--no-deps` to `justFlags`, otherwise the `install` steps will also run the dependent `build` step. We prefer to use our build.
