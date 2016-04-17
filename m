From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt4: add a toplevel entry for the version skype uses
Date: Sun, 17 Apr 2016 15:38:24 +0000
Message-ID: <14751.c211045145@nixpkgs.nixlore.dev>
In-Reply-To: <14751@nixpkgs.nixlore.dev>
References: <14751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14751#issuecomment-211045145
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding code change, I think a more nice approach would be to add just `qt4_clang` and specify in `release.nix` that we want to build only i686 version of it.
