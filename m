From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Thu, 13 Jul 2017 00:09:59 +0000
Message-ID: <24563.c314932640@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-314932640
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it happened for me as well recently, when updating from roughly 0d4431cf to 05aa2a58 (tracking `channels/nixos-unstable`), and `mv -iv ~/.config/ksmserverrc ~/.config/ksmserverrc.old-nix-store-paths` was enough to fix it.
