From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pidgin: solve searching for plugins
Date: Wed, 24 Sep 2014 06:30:17 +0000
Message-ID: <992.c56629953@nixpkgs.nixlore.dev>
In-Reply-To: <992@nixpkgs.nixlore.dev>
References: <992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/992#issuecomment-56629953
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ln -sf $(nix-build -A pidginotr)/lib/pidgin/pidgin-otr.\* ~/.purple/plugins/

I think it will be better to symlink it from ~/.nix-profile/lib/pidgin/...
In that way it should not be changed after updates.
