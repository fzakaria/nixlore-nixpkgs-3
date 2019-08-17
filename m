From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request (or bug?): make "enable allowUnfree" more clean about where $HOME is
Date: Sat, 17 Aug 2019 00:18:33 +0000
Message-ID: <66702.c522186898@nixpkgs.nixlore.dev>
In-Reply-To: <66702@nixpkgs.nixlore.dev>
References: <66702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66702#issuecomment-522186898
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm surprised that putting it in root's config.nix actually works. That seems like a bug.

Oh, for me, `allowUnfree` in the `configuration.nix` has _never_ worked. I've only been able to install nonfree software via `~/.config/nixpkgs/config.nix`
