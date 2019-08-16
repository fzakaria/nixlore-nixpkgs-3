From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request (or bug?): make "enable allowUnfree" more clean about where $HOME is
Date: Fri, 16 Aug 2019 10:46:16 +0000
Message-ID: <66702.c521968599@nixpkgs.nixlore.dev>
In-Reply-To: <66702@nixpkgs.nixlore.dev>
References: <66702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66702#issuecomment-521968599
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `nixos-rebuild` you should use `/etc/nixos/configuration.nix`
I'm surprised that putting it in root's `config.nix` actually works. That seems like a bug.
