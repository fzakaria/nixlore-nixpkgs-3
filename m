From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab service: fix preStart script
Date: Mon, 22 May 2017 21:59:03 +0000
Message-ID: <26000.c303231470@nixpkgs.nixlore.dev>
In-Reply-To: <26000@nixpkgs.nixlore.dev>
References: <26000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26000#issuecomment-303231470
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaik, the point of `==` is to perform pattern matching, but it's an extended syntax as far as traditional `test` is concerned. I suspect Bash is being helpful by supporting the extended syntax in its `test` builtin.
