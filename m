From: "iand675" <iand675@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbson: init at 1.1.10
Date: Sun, 23 Aug 2015 22:15:43 +0000
Message-ID: <9401.c133945762@nixpkgs.nixlore.dev>
In-Reply-To: <9401@nixpkgs.nixlore.dev>
References: <9401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9401#issuecomment-133945762
X-GitHub-Login: iand675
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the build fails without them. The only thing using the tar release buys is not having to run autogen.sh, but the downside is that it requires using the automake114x package instead of just using automake.
