From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: add libobjc to buildInputs of pkgs.bundlerEnv
Date: Tue, 15 Dec 2015 06:13:37 +0000
Message-ID: <11685.c164653412@nixpkgs.nixlore.dev>
In-Reply-To: <11685@nixpkgs.nixlore.dev>
References: <11685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11685#issuecomment-164653412
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

travis appears to be failing because this patch triggers a mass-rebuild of ruby packages. I'm not sure how much work that would be for hydra.
