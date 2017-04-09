From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Sun, 09 Apr 2017 01:08:28 +0000
Message-ID: <24563.c292756481@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-292756481
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay.  Well, `mv -iv ~/.config/ksmserverrc ~/.config/ksmserverrc.old-nix-store-paths` (while logged in to a console (non-kde) session) fixed the problem for me too.  Thanks!
