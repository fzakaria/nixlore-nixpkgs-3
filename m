From: "bakape" <bakape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 17:29:11 +0000
Message-ID: <43308.c405662420@nixpkgs.nixlore.dev>
In-Reply-To: <43308@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#issuecomment-405662420
X-GitHub-Login: bakape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>large amounts of files

That means large amounts of files that are not imported (thousands). Files that you try to import, but are already imported, will be hash-compared and ignored.
