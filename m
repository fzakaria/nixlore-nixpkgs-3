From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build wineWow by default
Date: Fri, 08 Dec 2017 15:51:40 +0000
Message-ID: <32435.c350297094@nixpkgs.nixlore.dev>
In-Reply-To: <32435@nixpkgs.nixlore.dev>
References: <32435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32435#issuecomment-350297094
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that 32-bit Wine has better compatibility, but in some cases you want 64-bit Wine prefix. The problem with `wineWow` is that complete build matrix is not available: e.g. there is no `wineUnstableWow`.
