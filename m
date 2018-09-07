From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Fri, 07 Sep 2018 00:16:08 +0000
Message-ID: <45030.c419281004@nixpkgs.nixlore.dev>
In-Reply-To: <45030@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-419281004
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a commit here: https://github.com/NixOS/nixpkgs/compare/master...baracoder:nvidiaBeta

* i686 assertion is moved to the package file
* 32bit libraries are generated in an extra lib32 output instead of calling pkgsi686
* I have tested with nvidia and nvidiaBeta as the selected driver both work as far as I can tell
