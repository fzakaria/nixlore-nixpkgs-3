From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnat: init at 9
Date: Thu, 05 Sep 2019 17:40:29 +0000
Message-ID: <62314.c528492224@nixpkgs.nixlore.dev>
In-Reply-To: <62314@nixpkgs.nixlore.dev>
References: <62314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62314#issuecomment-528492224
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is an instance of the intermittent build failure. It worked for me with 4 and with 8 cores. It might work if you try a few more times with `--cores 1`. Maybe we should just set `enableParallelBuilding = false;` on ghdl and gnat?
