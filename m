From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add NixOS modules search logic into libkmod
Date: Mon, 15 Aug 2016 21:21:25 +0000
Message-ID: <17738.c239932995@nixpkgs.nixlore.dev>
In-Reply-To: <17738@nixpkgs.nixlore.dev>
References: <17738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17738#issuecomment-239932995
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a discussion and review from @shlevy (thank you again very much) I've updated this PR with a new patch. As a highlight, `kmod` now has `--with-modulesdirs` configure option which allows us to drop the distro-specific patch.
