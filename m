From: "tripokey" <tripokey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kakoune connection breaks due changed TMPDIR inside nix-shell
Date: Sat, 08 Apr 2017 10:18:29 +0000
Message-ID: <24738.c292708718@nixpkgs.nixlore.dev>
In-Reply-To: <24738@nixpkgs.nixlore.dev>
References: <24738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24738#issuecomment-292708718
X-GitHub-Login: tripokey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Considering that TMPDIR might differ for tmux and kakoune regardless of wether NixOS is used or not I filed an issue for this in the kakoune repository:
https://github.com/mawww/kakoune/issues/1319
