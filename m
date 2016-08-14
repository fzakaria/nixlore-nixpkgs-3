From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkForce on environment.etc.*.source is broken
Date: Sun, 14 Aug 2016 15:59:43 +0000
Message-ID: <17237.c239681200@nixpkgs.nixlore.dev>
In-Reply-To: <17237@nixpkgs.nixlore.dev>
References: <17237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17237#issuecomment-239681200
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp do you agree that it might make sense to give the module system first-class understanding of "alternative" options like that, so that `mkForce` and friends work more intuitively on things like that? I can file another ticket for it if it seems worthwhile.
