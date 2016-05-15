From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb-10.1.9 won't install because of conflicting mysql_config binaries
Date: Sun, 15 May 2016 21:50:02 +0000
Message-ID: <12072.c219312795@nixpkgs.nixlore.dev>
In-Reply-To: <12072@nixpkgs.nixlore.dev>
References: <12072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12072#issuecomment-219312795
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

how hard would it be to wrap one of the outputs with `lib.lowPrio` ?
