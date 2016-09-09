From: "robertmassaioli" <robertmassaioli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Malformed symbol table linking libiconv-osx
Date: Fri, 09 Sep 2016 01:24:29 +0000
Message-ID: <15335.c245792072@nixpkgs.nixlore.dev>
In-Reply-To: <15335@nixpkgs.nixlore.dev>
References: <15335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15335#issuecomment-245792072
X-GitHub-Login: robertmassaioli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `--with-gcc=clang` step saved me a lot of debugging time. That worked for me.
