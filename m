From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add redis-3.0.0-rc2
Date: Tue, 20 Jan 2015 22:33:48 +0000
Message-ID: <5867.c70748461@nixpkgs.nixlore.dev>
In-Reply-To: <5867@nixpkgs.nixlore.dev>
References: <5867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5867#issuecomment-70748461
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expressions for particular version names normally have the `major.minor` scheme; e.g. instead of `3.nix`, we normally have `3.0.nix` (and then later perhaps `3.2.nix`). Would you mind renaming these? Thanks!
