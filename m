From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wabt: include header files
Date: Thu, 07 May 2020 11:29:20 +0000
Message-ID: <87141.c625197798@nixpkgs.nixlore.dev>
In-Reply-To: <87141@nixpkgs.nixlore.dev>
References: <87141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87141#issuecomment-625197798
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to compile the .c into a .a static-linking library? That'd probably be the best way to do it, this way `-lwasm2c` would work properly :)
