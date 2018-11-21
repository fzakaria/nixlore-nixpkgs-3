From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: 1.5.0.2 -> 1.5.1
Date: Wed, 21 Nov 2018 18:50:20 +0000
Message-ID: <50754.c440772793@nixpkgs.nixlore.dev>
In-Reply-To: <50754@nixpkgs.nixlore.dev>
References: <50754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50754#issuecomment-440772793
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed `meta.broken` because it should build with kernel 4.15 to 4.17 after:
https://github.com/DisplayLink/evdi/commit/90c26648acbe9a2f7ce4e0331e39045819323bf2
