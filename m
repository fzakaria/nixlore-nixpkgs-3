From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-external-data-checker: init at 0-unstable-2023-04-27
Date: Wed, 30 Dec 2026 12:08:26 +0000
Message-ID: <243652.c8220361447@nixpkgs.nixlore.dev>
In-Reply-To: <243652@nixpkgs.nixlore.dev>
References: <243652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243652#issuecomment-8220361447
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar is this still relevant?

From a cursory look, the would need to be updated to conform to current nixpkgs pracices (ie. package in `pkgs/by-name/...`, limit the use of `with`, possibly more) and the upstream revision needs update. Also, you should probably put yourself as maintainer (IDK if there are specific policies, but I'm not sure adding a niche package is gonna be of much benefit if nobody maintains it)
