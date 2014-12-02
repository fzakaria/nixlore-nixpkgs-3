From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: multiple matplotlib backends are broken
Date: Tue, 02 Dec 2014 13:16:44 +0000
Message-ID: <4500.c65228804@nixpkgs.nixlore.dev>
In-Reply-To: <4500@nixpkgs.nixlore.dev>
References: <4500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4500#issuecomment-65228804
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `python27Packages.pyqt4` and `sip` to `buildDepends` it also works for `nix-shell -argstr plotBackend Qt4Agg`. I could also produce a plot. However, I do get the same error message with Gtk3 (both cairo, and agg).
