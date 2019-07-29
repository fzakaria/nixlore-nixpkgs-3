From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: use static config for data files
Date: Mon, 29 Jul 2019 06:58:54 +0000
Message-ID: <65494.c515869993@nixpkgs.nixlore.dev>
In-Reply-To: <65494@nixpkgs.nixlore.dev>
References: <65494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65494#issuecomment-515869993
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @virusdave.

Would or is `DATADIR` not being set causing issues on linux?

> This allows the game to be executed from anywhere, not just from the package /bin

Does that mean the program looks for datafiles relative to where it was executed?
