From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad: Cannot use xmonad-contrib on NixOS.
Date: Fri, 03 Feb 2017 16:43:33 +0000
Message-ID: <22381.c277297714@nixpkgs.nixlore.dev>
In-Reply-To: <22381@nixpkgs.nixlore.dev>
References: <22381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22381#issuecomment-277297714
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, this should work (even with duplication of contrib/extras with option); at least it works for me. No instant idea what goes wrong; try cleaning `~/.xmonad` maybe (from object files and such)? Shouldn't be needed but who knows...
