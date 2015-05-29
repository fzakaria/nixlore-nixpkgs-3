From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails with "gitolite-init Fatal: fingerprinting failed for..."
Date: Fri, 29 May 2015 01:18:57 +0000
Message-ID: <7340.c106647846@nixpkgs.nixlore.dev>
In-Reply-To: <7340@nixpkgs.nixlore.dev>
References: <7340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7340#issuecomment-106647846
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The keydir should be in your gitolite datadir, which is /var/lib/gitolite in the default settings.
