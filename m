From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gVim does not recognise dead keys (for accents and diacritics)
Date: Fri, 03 Mar 2017 17:51:23 +0000
Message-ID: <23442.c284022846@nixpkgs.nixlore.dev>
In-Reply-To: <23442@nixpkgs.nixlore.dev>
References: <23442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23442#issuecomment-284022846
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm! Maybe `GTK_IM_MODULE=xim` helps me because I use an even larger Vim than `vimHugeX`. https://github.com/7c6f434c/7c6f434c-configurations/blob/master/custom-vim.nix (note that I have `ximSupport=true` there). No idea how much this adds to the closure if we make it the default; maybe for Huge and X it would be only logical. Stock `vimHugeX` does have the problem you describe.
