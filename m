From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Reduce AsciiDoctor closure size
Date: Wed, 08 Jan 2020 14:06:49 +0000
Message-ID: <77149.c572069996@nixpkgs.nixlore.dev>
In-Reply-To: <77149@nixpkgs.nixlore.dev>
References: <77149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77149#issuecomment-572069996
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect there will be packages that relied on the libxml2 Python
bindings being propagated, but don't know how I'd identify them.  The
libxml2 change is too big for nix-review to handle.  Any ideas?
