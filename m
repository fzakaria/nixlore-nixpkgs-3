From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxhexeditor: adding version 0.22
Date: Sat, 30 Aug 2014 17:54:45 +0000
Message-ID: <3719.c53965545@nixpkgs.nixlore.dev>
In-Reply-To: <3719@nixpkgs.nixlore.dev>
References: <3719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3719#issuecomment-53965545
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- There was a trailing whitespace after the last sentence in the long description
- No, it is not mandatory at all, I didn't mean to imply as such but if you are a user of the software and don't mind updating it sometimes then it would be great you were willing to do so. If not then that's fine too, no obligation! If you want to then you'll need to add yourself to `maintainers.nix` and change `meta.maintainers` to say something like `stdenv.lib.maintainers.robberer`.
