From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stuck trying to add a binary cache
Date: Sun, 07 Jul 2019 12:14:42 +0000
Message-ID: <64359.c508994970@nixpkgs.nixlore.dev>
In-Reply-To: <64359@nixpkgs.nixlore.dev>
References: <64359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64359#issuecomment-508994970
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try the following options (both) `--option binary-caches http://nixos-arm.dezgeg.me/channel --option binary-cache-public-keys nixos-arm.dezgeg.me-1:xBaUKS3n17BZPKeyxL4JfbTqECsT+ysbDJz29kLFRW0=%`

I thought I had tried that, although looking back through the history, it appears I had a typo, so it failed, and given that `--option binary-caches` is explicitly mentioned in the docs, while `--option binary-cache-public-keys` isn't, I assumed it wasn't allowed.

It does work with nixos-rebuild on arm btw (well it doesn't error: I haven't done any meaningful testing as I have the binary cache set in nix.conf now (thanks to @7c6f434c 's suggestion of setting NIX_CONF_DIR))
