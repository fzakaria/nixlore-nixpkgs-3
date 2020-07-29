From: "giacomocariello" <giacomocariello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MIPS cross compiler fails to build
Date: Wed, 29 Jul 2020 11:07:55 +0000
Message-ID: <77732.c665600270@nixpkgs.nixlore.dev>
In-Reply-To: <77732@nixpkgs.nixlore.dev>
References: <77732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77732#issuecomment-665600270
X-GitHub-Login: giacomocariello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elsewhere, the problem looks like --disable-float and --disable-atomic are missing on gcc configure flags. How can I apply those in crossSystem config?
