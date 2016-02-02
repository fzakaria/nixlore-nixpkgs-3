From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Activities icons should appear on app install
Date: Tue, 02 Feb 2016 12:27:45 +0000
Message-ID: <12757.c178549970@nixpkgs.nixlore.dev>
In-Reply-To: <12757@nixpkgs.nixlore.dev>
References: <12757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12757#issuecomment-178549970
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman It doesn't until you log out or call `kbuildsycoca5`. KDE has its own package manager that will do the latter automatically if you're using it, but of course it doesn't work with Nix.
