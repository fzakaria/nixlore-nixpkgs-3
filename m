From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.future: 0.15.2 -> 0.16.0
Date: Tue, 30 May 2017 10:22:44 +0000
Message-ID: <26220.c304837017@nixpkgs.nixlore.dev>
In-Reply-To: <26220@nixpkgs.nixlore.dev>
References: <26220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26220#issuecomment-304837017
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds reasonable!

Moved the expression to `./pkgs/development/python-modules/future/default.nix` and used `fetchPypi`.

Please note, that this is my first contribution besides a simple version bump. I do not really understand what I've done, I just changed things until my package compiled (and worked).
