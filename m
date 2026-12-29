From: "nrabulinski" <nrabulinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muvm: Detect NixOS by checking /run/current-system instead
Date: Tue, 29 Dec 2026 09:56:22 +0000
Message-ID: <608838.c8181640309@nixpkgs.nixlore.dev>
In-Reply-To: <608838@nixpkgs.nixlore.dev>
References: <608838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608838#issuecomment-8181640309
X-GitHub-Login: nrabulinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that a recent change? All of my machines still have /etc/NIXOS, and when I enter a shell in muvm, that file carries over so the detection works as expected. Can you point me to where nixpkgs removed /etc/NIXOS or when muvm stopped just overlaying on top of /etc and started constructing its own?
