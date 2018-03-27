From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus no longer works in firefox or chromium with gnome 3.28
Date: Tue, 27 Mar 2018 22:08:46 +0000
Message-ID: <37853.c376692124@nixpkgs.nixlore.dev>
In-Reply-To: <37853@nixpkgs.nixlore.dev>
References: <37853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37853#issuecomment-376692124
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have firefox and chromium installed in your user environment (nix-env)? If so, try updating with nix-env -u. I've had this same problem (with ibus-anthy) after rebuilding my system recently, until I updated my user environment as well.
