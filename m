From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppCenter for Pantheon desktop with our Flatpak backend
Date: Sat, 13 Jun 2020 17:00:21 +0000
Message-ID: <70214.c643649868@nixpkgs.nixlore.dev>
In-Reply-To: <70214@nixpkgs.nixlore.dev>
References: <70214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70214#issuecomment-643649868
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens you don't have to :)

another idea i had was to automatically package all AppCenter apps for Nix (https://github.com/NixOS/nixpkgs/issues/90244).

To have a great desktop experience with a graphical package manager, a packagekit backend would be perfect. That way we don't have to develop our own GUI and it's perfectly integrated in the desktop. (https://github.com/NixOS/nixpkgs/issues/21230)
