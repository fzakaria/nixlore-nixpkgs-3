From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages are installing "LICENSE" in /share/doc
Date: Thu, 14 Jun 2018 16:24:33 +0000
Message-ID: <35024.c397355647@nixpkgs.nixlore.dev>
In-Reply-To: <35024@nixpkgs.nixlore.dev>
References: <35024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35024#issuecomment-397355647
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Any ideas how this is coming up? It's kind of annoying & we can just add a rm $out/share/doc/LICENSE postInstall unless there is a better solution.
