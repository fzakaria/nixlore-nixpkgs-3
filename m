From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Mon, 20 Aug 2018 12:15:08 +0000
Message-ID: <45299.c414296065@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-414296065
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe 18.03 has a different gcc version? There was some discussion about weather or not "no hardware specific codes" should include sse2. I think they ended up disabling it but someone said that at least debians compiler made use of sse2 anyways IIRC.
