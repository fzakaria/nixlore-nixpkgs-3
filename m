From: "erosennin" <erosennin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktorrent: fix build with CMake 3.11
Date: Thu, 14 Jun 2018 04:40:16 +0000
Message-ID: <41944.c397168212@nixpkgs.nixlore.dev>
In-Reply-To: <41944@nixpkgs.nixlore.dev>
References: <41944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41944#issuecomment-397168212
X-GitHub-Login: erosennin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. Didn't know nix-prefetch-url doesn't work with fetchpatch.
