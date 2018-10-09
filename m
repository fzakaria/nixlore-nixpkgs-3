From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-optimise: do not run in container
Date: Tue, 09 Oct 2018 13:42:05 +0000
Message-ID: <48098.c428196490@nixpkgs.nixlore.dev>
In-Reply-To: <48098@nixpkgs.nixlore.dev>
References: <48098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48098#issuecomment-428196490
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I think we should remove the service and use `auto-optimise-store` instead.
