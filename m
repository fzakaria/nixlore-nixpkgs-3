From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater-scripts: Fix breakage
Date: Tue, 26 Nov 2019 13:38:31 +0000
Message-ID: <74264.c558632036@nixpkgs.nixlore.dev>
In-Reply-To: <74264@nixpkgs.nixlore.dev>
References: <74264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74264#issuecomment-558632036
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably need to backport this and https://github.com/NixOS/nixpkgs/commit/e716e86bedf7ca567f902317b9ce105253478e2c to stable, as the change that caused the breakage was also backported.
