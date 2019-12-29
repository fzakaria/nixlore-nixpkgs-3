From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm8 19.1.1 fails to bulid since mercurial update in 88a473fc12e24ba850ae4b120ae0c766d9dd6840
Date: Sun, 29 Dec 2019 23:36:21 +0000
Message-ID: <76527.c569552354@nixpkgs.nixlore.dev>
In-Reply-To: <76527@nixpkgs.nixlore.dev>
References: <76527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76527#issuecomment-569552354
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, affecting [clj-kondo](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/clj-kondo/default.nix) that depends on `graalvm8`
