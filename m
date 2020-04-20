From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mscgen: fix build
Date: Mon, 20 Apr 2020 04:44:27 +0000
Message-ID: <85580.c616305352@nixpkgs.nixlore.dev>
In-Reply-To: <85580@nixpkgs.nixlore.dev>
References: <85580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85580#issuecomment-616305352
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And last, i guess. Consider adding `outputs = [ "out" "man" ];`. This way the man pages are linked correctly.
