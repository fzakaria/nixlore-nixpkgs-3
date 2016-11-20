From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to disable binary cache
Date: Sun, 20 Nov 2016 01:42:02 +0000
Message-ID: <20542.c261752367@nixpkgs.nixlore.dev>
In-Reply-To: <20542@nixpkgs.nixlore.dev>
References: <20542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20542#issuecomment-261752367
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just pass `--option use-binary-caches false` to `nixos-rebuild` or `nix-env`?
