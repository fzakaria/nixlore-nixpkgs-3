From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapped gcc -V error message is not correct
Date: Fri, 04 Aug 2017 15:01:17 +0000
Message-ID: <26556.c320271524@nixpkgs.nixlore.dev>
In-Reply-To: <26556@nixpkgs.nixlore.dev>
References: <26556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26556#issuecomment-320271524
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For refence in case you use gcc48, workaround this by exporting `hardeningDisable=stackprotector`
