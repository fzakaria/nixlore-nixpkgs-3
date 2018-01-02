From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Tue, 02 Jan 2018 05:37:18 +0000
Message-ID: <33132.c354705743@nixpkgs.nixlore.dev>
In-Reply-To: <33132@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#issuecomment-354705743
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think just shipping all plugins is OK, but if you can make the plugin manager work, then it would probably be better to have it, because in theory it allows to install paid plugins. I'm not sure if it's flexible enough for Nix, perhaps it tries to write in Nix store which would mean it's not an option.

The only reason I haven't merged this yet is that I still need to rebuild rtmidi/glut dependents in order to ensure that updates don't break anything. I should receive access to [aarch64-build-box](https://github.com/nix-community/aarch64-build-box) pretty soon, then I'll be able to do that.
