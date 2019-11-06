From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra fails at runtime due to buildPerlPackage changes
Date: Wed, 06 Nov 2019 01:44:30 +0000
Message-ID: <72783.c550103261@nixpkgs.nixlore.dev>
In-Reply-To: <72783@nixpkgs.nixlore.dev>
References: <72783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72783#issuecomment-550103261
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`rt`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/rt/default.nix) might have the same problem. I'm not sure if all transitive dependencies are explicitly included there.
