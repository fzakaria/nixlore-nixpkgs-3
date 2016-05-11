From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: playonlinux can't find libgobject
Date: Wed, 11 May 2016 05:58:15 +0000
Message-ID: <14914.c218368993@nixpkgs.nixlore.dev>
In-Reply-To: <14914@nixpkgs.nixlore.dev>
References: <14914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14914#issuecomment-218368993
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another note: setting `LD_LIBRARY_PATH=${pkgs.glib.out}/lib` fixes this issue, however I'm not quite sure what the best way is to incorporate that into the wxPython derivation. Adding `glib.out` to `buildInputs` or `propagatedBuildInputs` doesn't fix it.
