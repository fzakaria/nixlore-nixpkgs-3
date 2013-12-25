From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding IntelliJ IDEA13 Community and Ultimate
Date: Wed, 25 Dec 2013 23:14:18 +0000
Message-ID: <1336.c31206832@nixpkgs.nixlore.dev>
In-Reply-To: <1336@nixpkgs.nixlore.dev>
References: <1336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1336#issuecomment-31206832
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry for not being more precise; I didn't mean that you could only have _one_ parameter per line, I meant that when a line that is more than ~80 chars it should be broken up.

I did that small whitespace change in the first lines and removed "which" from buildInputs (because it was only needed in the wrapper.) And then I pushed it to master.

Thanks!
