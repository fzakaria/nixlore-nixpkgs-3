From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtkeychain: add libsecret support
Date: Sat, 27 Apr 2019 23:11:08 +0000
Message-ID: <60327.r231439893@nixpkgs.nixlore.dev>
In-Reply-To: <60327@nixpkgs.nixlore.dev>
References: <60327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60327#pullrequestreview-231439893
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I'm not sure either, when I took the maintainership for `nextcloud-client`, a wrapper was already used for `libgnome-keyring` back then.

> libsecret is in its closure.

I'm probably missing something right now, but doesn't `libsecret` need to be in `nextcloud-clients`'s rpath to be found?
