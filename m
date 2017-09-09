From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailpile now available as 1.0rc1
Date: Sat, 09 Sep 2017 16:39:09 +0000
Message-ID: <28111.c328288585@nixpkgs.nixlore.dev>
In-Reply-To: <28111@nixpkgs.nixlore.dev>
References: <28111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28111#issuecomment-328288585
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it works! (I had to manually download the tarball and say "nix-env -f file://$PWD/mailpile.tar -i" because it seems nix cached the previous tarball somewhere.)
