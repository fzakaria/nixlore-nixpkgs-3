From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Fri, 15 Dec 2017 23:47:11 +0000
Message-ID: <32651.c352139560@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352139560
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The users of NixOS 17.09 and older can not use OpenGL applications built from Nixpkgs `master` branch because of the glibc upgrade. Could you install solvespace with `nix-env -f https://github.com/NixOS/nixpkgs/archive/release-17.09.tar.gz -iA solvespace` and try using that? Note that we no longer maintain NixOS 17.03.
