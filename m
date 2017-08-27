From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt5: Fallback to mktemp -d for temporary QT root.
Date: Sun, 27 Aug 2017 09:23:49 +0000
Message-ID: <28237.c325187074@nixpkgs.nixlore.dev>
In-Reply-To: <28237@nixpkgs.nixlore.dev>
References: <28237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28237#issuecomment-325187074
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have a shell hook, which is called before `nix-shell` exits? Then we could clean the temporary directory properly.
