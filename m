From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do these errors differ in nix-env and nix-shell?
Date: Thu, 12 Mar 2015 12:05:29 +0000
Message-ID: <6769.c78467740@nixpkgs.nixlore.dev>
In-Reply-To: <6769@nixpkgs.nixlore.dev>
References: <6769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6769#issuecomment-78467740
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin you still have to create an empty dir in the nix store, and you can't as user. Too bad the filesystem itself is not unsharable :P

Btw you can test the install phase by setting a temp $out variable.
