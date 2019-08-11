From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix build
Date: Sun, 11 Aug 2019 15:55:17 +0000
Message-ID: <66229.c520239220@nixpkgs.nixlore.dev>
In-Reply-To: <66229@nixpkgs.nixlore.dev>
References: <66229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66229#issuecomment-520239220
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please do not use a custom builder function unless really necessary. I know it's documented as *the way* with Qt5, but we should avoid it when possible.
