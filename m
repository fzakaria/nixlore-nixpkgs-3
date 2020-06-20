From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use zstd for ISO and SD images
Date: Sat, 20 Jun 2020 15:59:06 +0000
Message-ID: <85947.c647013302@nixpkgs.nixlore.dev>
In-Reply-To: <85947@nixpkgs.nixlore.dev>
References: <85947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85947#issuecomment-647013302
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen No strong opinion about 8a67595. If you think zstd does not belong to a base system, open a PR with a revert. The cross-compilation of zstd was fixed in https://github.com/NixOS/nixpkgs/pull/91177
