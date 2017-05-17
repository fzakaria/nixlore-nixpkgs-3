From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk+ 2 doesn't recognize default themes
Date: Wed, 17 May 2017 18:38:47 +0000
Message-ID: <25838.c302189950@nixpkgs.nixlore.dev>
In-Reply-To: <25838@nixpkgs.nixlore.dev>
References: <25838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25838#issuecomment-302189950
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some digging turned up this patch from our Guix friends 😄 - https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/patches/gtk2-theme-paths.patch - which enables gtk+2 to search through `$XDG_DATA_DIRS`
