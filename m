From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build wineWow by default
Date: Thu, 05 Jul 2018 16:51:18 +0000
Message-ID: <32435.c402785837@nixpkgs.nixlore.dev>
In-Reply-To: <32435@nixpkgs.nixlore.dev>
References: <32435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32435#issuecomment-402785837
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still we should consider building winewow by default (and have `wine` attr point to that). I don't know of any regressions that this might cause as long as one creates a 32-bit Wine prefix.
