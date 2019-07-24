From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 24 Jul 2019 07:42:45 +0000
Message-ID: <64989.c514518932@nixpkgs.nixlore.dev>
In-Reply-To: <64989@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#issuecomment-514518932
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are the python-modules being called in `all-packages.nix`?
That is something we should never be doing, unless it's to alias an application as @jonringer mentioned.
