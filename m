From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/munin: port to python
Date: Wed, 04 Dec 2019 22:22:32 +0000
Message-ID: <74935.c561866620@nixpkgs.nixlore.dev>
In-Reply-To: <74935@nixpkgs.nixlore.dev>
References: <74935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74935#issuecomment-561866620
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

munin was broken by a perl change: https://github.com/NixOS/nixpkgs/issues/70930. A new perl has been released (5.30.1), so updating perl should unbreak munin.
