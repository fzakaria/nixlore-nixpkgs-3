From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: util-linux `look` searches for `/usr/share/dict/words` which does not exist
Date: Fri, 24 Feb 2017 01:12:49 +0000
Message-ID: <16545.c282173880@nixpkgs.nixlore.dev>
In-Reply-To: <16545@nixpkgs.nixlore.dev>
References: <16545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16545#issuecomment-282173880
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't look like any package is specifically providing it. Maybe we should package the words package as described in the Arch User Repository ( https://git.archlinux.org/svntogit/community.git/tree/trunk/PKGBUILD?h=packages/words ) and add it as a dependency on util-linux
