From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.shellAliases not honored for `ls`
Date: Mon, 05 Mar 2018 03:14:06 +0000
Message-ID: <36282.c370298283@nixpkgs.nixlore.dev>
In-Reply-To: <36282@nixpkgs.nixlore.dev>
References: <36282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36282#issuecomment-370298283
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use zsh, then environment.shellAliases is not used, you have to add it yourself which is counterintuitive IMO.
