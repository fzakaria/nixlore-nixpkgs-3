From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/test-driver: EFI variables lose their flags on read
Date: Mon, 21 Dec 2026 04:46:08 +0000
Message-ID: <605034.c7901873249@nixpkgs.nixlore.dev>
In-Reply-To: <605034@nixpkgs.nixlore.dev>
References: <605034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605034#issuecomment-7901873249
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flags get written to the named fields and then the flags gets cleared. Yeah not the best design.
