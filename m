From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Wed, 06 May 2020 13:37:04 +0000
Message-ID: <86480.c624654277@nixpkgs.nixlore.dev>
In-Reply-To: <86480@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#issuecomment-624654277
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think https://github.com/NixOS/nixpkgs/issues/45492#issuecomment-418903252 is necessary. If the issue still occurs, it's likely very limited, and won't occur in most cases, and I don't think enabling Steam should be doing system-wide changes unless it's necessary without making it clear they occur.

Keep in mind in Ubuntu, the number of open file handles is 1024, matching NixOS's value. Therefore, if having such a file handle limit causes issues, it will also cause them on Ubuntu.
