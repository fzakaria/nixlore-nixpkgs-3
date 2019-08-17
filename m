From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installShellFiles: init
Date: Sat, 17 Aug 2019 04:22:06 +0000
Message-ID: <65211.c522203134@nixpkgs.nixlore.dev>
In-Reply-To: <65211@nixpkgs.nixlore.dev>
References: <65211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65211#issuecomment-522203134
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the previous structured versions allowed to load completion while in nix-shell (which was great). The new one will work only after postInstall :(
