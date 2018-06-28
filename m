From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git fails on /nix/var/nix/db is not writeable
Date: Thu, 28 Jun 2018 12:11:41 +0000
Message-ID: <38150.c401013455@nixpkgs.nixlore.dev>
In-Reply-To: <38150@nixpkgs.nixlore.dev>
References: <38150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38150#issuecomment-401013455
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a script that used `nix-prefetch-url` from an explicitly pinned down old version of nixpkgs. So I just updated the nixpkgs version in the script source.
