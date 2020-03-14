From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 05:28:48 +0000
Message-ID: <82537.c599014130@nixpkgs.nixlore.dev>
In-Reply-To: <82537@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#issuecomment-599014130
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified that the derivation builds correctly, and that the version number matches other Tailscale distro releases (the versioning is a bit fragile upstream right now, so it's not easy to figure out which commit hash == which version number).
