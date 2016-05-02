From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciidoctor: Init at 1.5.4
Date: Mon, 02 May 2016 18:45:56 +0000
Message-ID: <15135.c216324614@nixpkgs.nixlore.dev>
In-Reply-To: <15135@nixpkgs.nixlore.dev>
References: <15135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15135#issuecomment-216324614
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip.

If I understand well, the derivation exposes a shell script that will call the given executable with the specified environment. This should do the trick but it adds a layer when none is needed. The environment of the executables are fine. I guess I could just `rm` the binaries I don't want.
