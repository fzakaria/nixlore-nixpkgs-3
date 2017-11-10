From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mod_php pcre groups are broken with pcre.jit = true
Date: Fri, 10 Nov 2017 14:39:25 +0000
Message-ID: <31451.c343490084@nixpkgs.nixlore.dev>
In-Reply-To: <31451@nixpkgs.nixlore.dev>
References: <31451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31451#issuecomment-343490084
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't fully understand what might be the full implications of doing that but FWIW building PHP against Nix provided `pcre` package (rather than the one bundled with PHP) fixes this particular issue.
