From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: split gnome3 and gnome2 deps
Date: Wed, 03 Jun 2020 07:23:00 +0000
Message-ID: <73407.c638010220@nixpkgs.nixlore.dev>
In-Reply-To: <73407@nixpkgs.nixlore.dev>
References: <73407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73407#issuecomment-638010220
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both gtk2/gtk3 is only a runtime dependency, not even a build dependency: https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/java-openjdk#n179
Therefor I think we could drop gtk2. It seems to be used for themes.
