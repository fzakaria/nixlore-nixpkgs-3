From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs.biber for Darwin (alt)
Date: Tue, 28 May 2019 14:55:58 +0000
Message-ID: <62156.c496552818@nixpkgs.nixlore.dev>
In-Reply-To: <62156@nixpkgs.nixlore.dev>
References: <62156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62156#issuecomment-496552818
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @volth, thank you for reviewing this. When I encountered this shebang issue (https://github.com/NixOS/nixpkgs/issues/35353), my initial instinct was that this shebang injection mechanism should eventually be removed as not robust. If this is the eventual goal, then perhaps the `builder.sh` bloat can be tolerated as an intermediate step.
