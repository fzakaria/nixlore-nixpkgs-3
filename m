From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] windows improvements, mainly cross: linux -> mingw
Date: Tue, 26 Apr 2016 15:42:24 +0000
Message-ID: <14920.c214788082@nixpkgs.nixlore.dev>
In-Reply-To: <14920@nixpkgs.nixlore.dev>
References: <14920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14920#issuecomment-214788082
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactly, the autotools patch allows us to remove almost all the ugly hacks. I'm not sure how to check whether we have autotools or not in the bootstrap. There is probably a very simple command that gives us the immediate answer to that question... I'll try to figure it out.

In any case I certainly don't mean to hold up the whole effort, which I like very much.
