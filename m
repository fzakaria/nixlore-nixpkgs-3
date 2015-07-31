From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Fri, 31 Jul 2015 17:47:49 +0000
Message-ID: <247.c126769535@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-126769535
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 1ce5c9683656f4aabe316f59cdafa74a7ce1b123 should also fix missing icons for user installed applications (via `nix-env`). Did you test it?

I just installed _dwb_ and _midori_ in my environment. The first application ships an icon under `$out/share/pixmaps` and the latter one `$out/share/icons/hicolor`. Both are working for me. Don't forget to restart gnome shell
