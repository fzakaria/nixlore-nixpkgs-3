From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Sat, 16 Dec 2017 00:11:56 +0000
Message-ID: <32651.c352142760@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352142760
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Orivej, thanks for comment about version, I'm tray upgrade now.

Variant nix-env -f https://github.com/NixOS/nixpkgs/archive/release-17.09.tar.gz -iA solvespace
 don't work - result eq nix-env -iA solvespace
(solvespace:17038): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
