From: "zzantares" <zzantares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: next-browser : UI is blank
Date: Sun, 16 Mar 2025 22:40:31 +0000
Message-ID: <81367.c2727690183@nixpkgs.nixlore.dev>
In-Reply-To: <81367@nixpkgs.nixlore.dev>
References: <81367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81367#issuecomment-2727690183
X-GitHub-Login: zzantares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me it started working when wrapping the derivation with [NixGL](https://github.com/nix-community/nixGL) `config.lib.nixGL.wrap nyxt` (I'm using HomeManager).
