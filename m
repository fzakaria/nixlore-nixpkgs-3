From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: unable to download: HTTP error 200 (curl error: Timeout was reached);
Date: Fri, 19 Jul 2019 02:53:30 +0000
Message-ID: <65015.c513070293@nixpkgs.nixlore.dev>
In-Reply-To: <65015@nixpkgs.nixlore.dev>
References: <65015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65015#issuecomment-513070293
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got lots of errors from Japan. Had to rerun ~7 times my nix-shell before it was able to fetch everything. On discourse, someone says to use -j1 : `The HTTP error 200 (curl error: Timeout was reached); problem also occurs for me, though limiting to one job with -j1 fixes it.`
I will try next time. The errors are kinda cryptic (error "9") so it's kinda depressing.
