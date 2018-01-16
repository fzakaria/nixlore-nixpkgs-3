From: "bryaan" <bryaan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3-3.6.4 could not download from any binary cache
Date: Tue, 16 Jan 2018 15:56:28 +0000
Message-ID: <33852.c358008963@nixpkgs.nixlore.dev>
In-Reply-To: <33852@nixpkgs.nixlore.dev>
References: <33852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33852#issuecomment-358008963
X-GitHub-Login: bryaan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the configs I am comparing are the same.  The first config set has graphical.nix (Gnome) enabled, but will always fail with that python error.  Now I modify that set of config scripts to do a text.nix install; that is the only change.  Install works, I get to a boot screen, I run the `sed` command now to switch back to the graphical.nix install, and now the set of config files *is* exactly the same as the non-working original, except now it's `magically` working.

Quite sure this shouldn't be happening.
