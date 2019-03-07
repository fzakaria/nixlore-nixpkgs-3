From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmus: add mpris support on linux
Date: Thu, 07 Mar 2019 19:58:01 +0000
Message-ID: <57004.c470671400@nixpkgs.nixlore.dev>
In-Reply-To: <57004@nixpkgs.nixlore.dev>
References: <57004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57004#issuecomment-470671400
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij Looks like systemd from the Makefile: https://github.com/cmus/cmus/blob/967a470b31ed2e6fc737ae523ba24b4dfdf81595/Makefile#L25

No need to make optional as systemd is a hard dependency on Linux.
