From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i18n.defaultLocale is not respected in many programs
Date: Mon, 14 Jan 2019 17:13:19 +0000
Message-ID: <46569.c454084454@nixpkgs.nixlore.dev>
In-Reply-To: <46569@nixpkgs.nixlore.dev>
References: <46569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46569#issuecomment-454084454
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, setting `intl.locale.requested=""` is what [Arch](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/firefox#n119) and [Ubuntu](https://bazaar.launchpad.net/~mozillateam/firefox/firefox.disco/view/head:/debian/vendor-gre.js#L12) do.
