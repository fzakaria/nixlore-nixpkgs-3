From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Thu, 29 Nov 2018 03:54:50 +0000
Message-ID: <51195.c442697485@nixpkgs.nixlore.dev>
In-Reply-To: <51195@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#issuecomment-442697485
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also possible to fetch the patch directory at once, and override `patchPhase` to use all the patches in the directory… if the default `patchPhase` doesn't already recurse in directories when a directory is passed in `patches`.
