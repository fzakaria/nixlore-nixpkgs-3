From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taffybar-1.0.2: gcc command line is too long because of repeated flags
Date: Mon, 04 Jun 2018 09:10:56 +0000
Message-ID: <40013.c394286981@nixpkgs.nixlore.dev>
In-Reply-To: <40013@nixpkgs.nixlore.dev>
References: <40013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40013#issuecomment-394286981
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvanMalison I have just tried the latest master version from `taffybar` and it works without the `  strictDeps = true;` line.
