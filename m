From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging firefox extensions
Date: Fri, 03 Jun 2016 18:19:21 +0000
Message-ID: <15959.c223654244@nixpkgs.nixlore.dev>
In-Reply-To: <15959@nixpkgs.nixlore.dev>
References: <15959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15959#issuecomment-223654244
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making `${firefox-unwrapped}/lib/firefox-xx.x.x/browser/extensions` a symlink is not feasible because it wouldn't work if Firefox is installed via `nix-env`.

Maybe Firefox has an environment variable similar to `MOZ_PLUGIN_PATH` for extensions?
