From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineWow64: enable arm64ec and preserve ARM64X headers on aarch64-linux
Date: Thu, 17 Dec 2026 03:09:50 +0000
Message-ID: <601129.c7793637382@nixpkgs.nixlore.dev>
In-Reply-To: <601129@nixpkgs.nixlore.dev>
References: <601129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601129#issuecomment-7793637382
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated https://github.com/NixOS/nixpkgs/pull/598316 with a fix for the ARM64EC issue on Linux. I also added aarch64-linux NixOS tests, which caught the issue and disabled ARM64EC on Wine 11.0.
