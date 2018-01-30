From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: runLaTeX not working
Date: Tue, 30 Jan 2018 22:53:03 +0000
Message-ID: <34346.c361762280@nixpkgs.nixlore.dev>
In-Reply-To: <34346@nixpkgs.nixlore.dev>
References: <34346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34346#issuecomment-361762280
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work if you pass an additional parameter ```texPackages = { inherit (pkgs.texlive) scheme-full; }```?
