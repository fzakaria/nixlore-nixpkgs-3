From: "Artoria2e5" <Artoria2e5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env -u` replaces nixos.audacious with nixos.audaciousQt5
Date: Fri, 17 May 2024 06:56:06 +0000
Message-ID: <22673.c2116879260@nixpkgs.nixlore.dev>
In-Reply-To: <22673@nixpkgs.nixlore.dev>
References: <22673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22673#issuecomment-2116879260
X-GitHub-Login: Artoria2e5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, the qt/gtk separation was again abolished in 7f64f213908a5e6cd10a32472eb766d34f37d6f3. I wouldn't really blame gebner for what happened though: the upstream has indeed stated that they want to focus on Qt in the future.

That said, anyone interested is still welcome to make a Qt-less build; https://aur.archlinux.org/packages/audacious-gtk3 shows it's still possible.

* * *
about that focus thing: they seem to have walked it back in https://audacious-media-player.org/news/59-audacious-4-4-beta1-released. now gtk3 is back to "no[t] considered legacy".
