From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.django: 1.11 -> 2.2
Date: Thu, 06 Feb 2020 19:54:01 +0000
Message-ID: <78711.c583080917@nixpkgs.nixlore.dev>
In-Reply-To: <78711@nixpkgs.nixlore.dev>
References: <78711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78711#issuecomment-583080917
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the definition of `mailman-web` (in `all-packages.nix`) to use use django-1.11 (the one used in the module). Hopefully it will be updated to support django-2.2 before django-1.11 reaches EOL (or I’ll do it if I have some time)
