From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't owerride wrapper
Date: Fri, 27 May 2016 10:21:23 +0000
Message-ID: <15743.c222112433@nixpkgs.nixlore.dev>
In-Reply-To: <15743@nixpkgs.nixlore.dev>
References: <15743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15743#issuecomment-222112433
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still can't figure out yet one thing: if I use `callPackage` from function, it say `error: ‘rxvt_unicode-with-plugins_patched’ at /etc/nixos/configuration.nix:413:11 called without required argument ‘plugins’`. And I can't find where those `plugins` I should get?
