From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: use static config for data files
Date: Sun, 04 Aug 2019 20:28:04 +0000
Message-ID: <65494.c518033658@nixpkgs.nixlore.dev>
In-Reply-To: <65494@nixpkgs.nixlore.dev>
References: <65494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65494#issuecomment-518033658
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, what is the expected directory of `DATADIR`?
Would that be `$out/share` or `$out/dat` or is it inferred from the parent directory?
