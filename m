From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Tue, 09 Jul 2019 02:10:39 +0000
Message-ID: <64453.c509458367@nixpkgs.nixlore.dev>
In-Reply-To: <64453@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#issuecomment-509458367
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the package gets too big then split outputs look the way forward. I don't know how other packages do it, maybe you can find one and look how they do it. You may need upstream changes or use substituteAll (the nix abstraction over sed)
