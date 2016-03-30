From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos timezone: set /etc/timezone which is needed by python
Date: Wed, 30 Mar 2016 02:28:47 +0000
Message-ID: <14285.c203200149@nixpkgs.nixlore.dev>
In-Reply-To: <14285@nixpkgs.nixlore.dev>
References: <14285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14285#issuecomment-203200149
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose we close this issue, as python core (3.5 tested locally) doesn't appear to use it, as tested via strace.
