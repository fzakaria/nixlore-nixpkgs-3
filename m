From: "dcbaker" <dcbaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa fails to (cross-)compile
Date: Fri, 29 May 2020 21:48:08 +0000
Message-ID: <88961.c636207197@nixpkgs.nixlore.dev>
In-Reply-To: <88961@nixpkgs.nixlore.dev>
References: <88961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88961#issuecomment-636207197
X-GitHub-Login: dcbaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh don't get me started on wayland scanner, lol. I tried to fix that mess but upstream thinks fixing it makes their build too complicated and wont take patches. So yes, I think you need to build and package wayland scanner separate if you need to cross compile wayland.
