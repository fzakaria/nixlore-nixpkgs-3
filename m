From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Mon, 29 Apr 2019 21:48:25 +0000
Message-ID: <60423.c487756308@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#issuecomment-487756308
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks fine, haven't built or tested it though. `sourceRoot = "."` shouldn't be necessary. If the differences between the files are mostly just `vscode -> vscodium` deduplicating would be better, though it's fine without it, if I remember I'll do it with the next update.
