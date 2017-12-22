From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speechd: 0.8.5 -> 0.8.8, refactored
Date: Fri, 22 Dec 2017 21:52:11 +0000
Message-ID: <32924.c353680313@nixpkgs.nixlore.dev>
In-Reply-To: <32924@nixpkgs.nixlore.dev>
References: <32924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32924#issuecomment-353680313
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-added python dependency to build python bindings and changed `python3Packages.callPackage` back to `callPackage`.
