From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Tue, 29 Jul 2025 15:37:19 +0000
Message-ID: <81815.c3133068717@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-3133068717
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another suggestion: drop ttrk in favor of attrk (reason: ttrk relies on OSS & /dev/midi* symlinks, while attrk is an updated version of ttrk relying on pure ALSA + various extra features/fixes)
