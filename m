From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ati-drivers: fix download
Date: Sat, 28 Dec 2013 16:51:48 +0000
Message-ID: <1380.c31300035@nixpkgs.nixlore.dev>
In-Reply-To: <1380@nixpkgs.nixlore.dev>
References: <1380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1380#issuecomment-31300035
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently hydra just indiscriminately distributes its whole `/nix/store` as a binary cache, so it would have to be updated to only serve an allowed subset for this to be OK
