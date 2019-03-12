From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Tue, 12 Mar 2019 00:50:06 +0000
Message-ID: <56720.c471800480@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-471800480
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've discovered bug-report #56889, which is an example of what can happen when option is not typed. **I think "ensureUsers" should be converted to typed submodule, both here and in MySQL.**

@florianjacob As the original author of the ensureDatabases & ensureUsers options in the mysql module would you be motivated to tackle this?
