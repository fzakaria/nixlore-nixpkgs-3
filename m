From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amarok: add last.fm support, bump version
Date: Sun, 14 Jun 2020 21:14:35 +0000
Message-ID: <88016.c643823055@nixpkgs.nixlore.dev>
In-Reply-To: <88016@nixpkgs.nixlore.dev>
References: <88016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88016#issuecomment-643823055
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One more question -- should the `liblastfm` attribute in `all-packages.nix` be moved inside the Qt5 library list, in the `mkLibsForQt5` attribute? Not sure what the conventions are here.

That seems reasonable to me.
cc @ttuegel
