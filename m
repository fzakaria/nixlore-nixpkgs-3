From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor: fix dangling ascidoctor-safe symlink
Date: Tue, 12 May 2020 11:36:20 +0000
Message-ID: <87646.r409952455@nixpkgs.nixlore.dev>
In-Reply-To: <87646@nixpkgs.nixlore.dev>
References: <87646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87646#pullrequestreview-409952455
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I guess they removed the executable.
If it's not working right now this change won't make it worse anyway. Also, one can access safe mode with the `--safe` argument anyway.
:shipit:

Reviewed-by: yacinehmito <yacinehmito@users.noreply.github.com>
