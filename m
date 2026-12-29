From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.openafs: sign kernel module
Date: Tue, 29 Dec 2026 18:25:10 +0000
Message-ID: <605838.c8195553539@nixpkgs.nixlore.dev>
In-Reply-To: <605838@nixpkgs.nixlore.dev>
References: <605838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605838#issuecomment-8195553539
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, reverted back to a943e0e462ff984a4b8ff4ae0c9107a107cabc9f

I didn't know those options were being set via `XZ_OPTS`.
