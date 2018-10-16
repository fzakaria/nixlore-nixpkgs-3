From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Poezio bump
Date: Tue, 16 Oct 2018 14:10:30 +0000
Message-ID: <48545.r165180677@nixpkgs.nixlore.dev>
In-Reply-To: <48545@nixpkgs.nixlore.dev>
References: <48545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48545#pullrequestreview-165180677
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi,

Thanks for the PR,

Can the `slixmpp` declaration be moved outside of the `python-packages.nix` file while it is being updated? (it should go into `pkgs/development/python-modules/slixmpp/default.nix`).

On another subject, I guess (hope) we can depend on `gnupg` instead of `gnupg1`. This will require some investigation and tests, but it would be nice to rely on the main maintained branch instead of the old 1 branch.

I have built and launched your updated version of `poezio` and it works as expected! Thanks
