From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pname for criterion conflicts with same name Haskell package
Date: Mon, 09 Dec 2019 21:09:44 +0000
Message-ID: <75354.c563440256@nixpkgs.nixlore.dev>
In-Reply-To: <75354@nixpkgs.nixlore.dev>
References: <75354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75354#issuecomment-563440256
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should avoid using `nix-env -i <name>`. Use `nix-env -iA <attribute>` instead.
