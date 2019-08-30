From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxdiff: drop the old qt4 version in favour of qt5
Date: Fri, 30 Aug 2019 04:52:29 +0000
Message-ID: <67498.c526454700@nixpkgs.nixlore.dev>
In-Reply-To: <67498@nixpkgs.nixlore.dev>
References: <67498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67498#issuecomment-526454700
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, `nix-prefetch-url` on what? The new expression uses `fetchFromBitbucket`, which unpacks.

Local build produces the same hash mismatch error as ofBorg.
