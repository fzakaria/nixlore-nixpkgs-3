From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing: use gutenprint by default
Date: Sun, 06 Mar 2016 00:25:04 +0000
Message-ID: <5155.c192766891@nixpkgs.nixlore.dev>
In-Reply-To: <5155@nixpkgs.nixlore.dev>
References: <5155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5155#issuecomment-192766891
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think it is okay to include that? `gutenprint` is quite a big package.
How about changing the example to `[ pkgs.sqlix pkgs.gutenprint ]` so users (who are probably familiar with the name immediately recognize it and also find it with a general search?
