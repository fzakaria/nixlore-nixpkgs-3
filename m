From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36.pkgs.simplejson build fails on macOS
Date: Sun, 04 Jun 2017 16:08:37 +0000
Message-ID: <26171.c306049451@nixpkgs.nixlore.dev>
In-Reply-To: <26171@nixpkgs.nixlore.dev>
References: <26171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26171#issuecomment-306049451
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass `doCheck = !stdenv.isDarwin;`
