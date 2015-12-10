From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.basemap: enabled
Date: Thu, 10 Dec 2015 09:50:17 +0000
Message-ID: <11578.c163559290@nixpkgs.nixlore.dev>
In-Reply-To: <11578@nixpkgs.nixlore.dev>
References: <11578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11578#issuecomment-163559290
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, I only know that it requires `numpy` which is not available on `pypy`. Do you prefer that I explicitly mention the `disabled = isPyPy` or do I assume that the `numpy` dependency is enough ?
