From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cmake: 3.11.2 -> 3.12.1
Date: Mon, 13 Aug 2018 08:16:48 +0000
Message-ID: <44910.c412442080@nixpkgs.nixlore.dev>
In-Reply-To: <44910@nixpkgs.nixlore.dev>
References: <44910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44910#issuecomment-412442080
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KiCad fixed their CMake 3.11 incompatibility long before the 5.0.0 release, and both `kicad` and `kicad-unstable` build locally for me. This PR should be ready to go.

(KiCad fix in git mirror of upstream: https://github.com/KiCad/kicad-source-mirror/commit/2e0b75c058d676f427328506bbf3bc10079da117)
