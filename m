From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netadata: enable simple sandboxing
Date: Fri, 15 May 2020 19:22:29 +0000
Message-ID: <87867.c629435773@nixpkgs.nixlore.dev>
In-Reply-To: <87867@nixpkgs.nixlore.dev>
References: <87867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87867#issuecomment-629435773
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed `ProtectHome` to `"read-only";`. Mounted folders in `/home` were not viewed.
