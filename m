From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: http-parser fails to build
Date: Thu, 25 Feb 2016 18:02:37 +0000
Message-ID: <12390.c188905872@nixpkgs.nixlore.dev>
In-Reply-To: <12390@nixpkgs.nixlore.dev>
References: <12390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12390#issuecomment-188905872
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. libgit2 fails due to a different reason for me: A missing `libiconv` dependency.
