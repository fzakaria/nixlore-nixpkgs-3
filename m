From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kicad: link through /lib and /share from kicad.base
Date: Fri, 24 Jul 2020 04:04:47 +0000
Message-ID: <88923.c663337533@nixpkgs.nixlore.dev>
In-Reply-To: <88923@nixpkgs.nixlore.dev>
References: <88923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88923#issuecomment-663337533
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will linking through /share also fix the missing desktop icons associated with the Kicad applications, or would we also need to add `desktopItem = makeDesktopItem { ... };` to address that?
