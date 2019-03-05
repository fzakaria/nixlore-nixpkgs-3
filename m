From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pugixml: Fix pkg-config file installation and use fetchFromGitHub [19.03]
Date: Tue, 05 Mar 2019 12:29:59 +0000
Message-ID: <56832.c469662464@nixpkgs.nixlore.dev>
In-Reply-To: <56832@nixpkgs.nixlore.dev>
References: <56832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56832#issuecomment-469662464
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tokudan Could you maybe start this with an empty `.config/filezilla`?

I already tried that. I guess it's a conflict with my 18.09 installation or my specific Gnome/GTK configuration.

Since it works for @jokogr and since it's been approved by pSub, I guess it's ready for #56826 to fix the Filezilla failure.
