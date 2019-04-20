From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ejabberd: refactor module, add test
Date: Sat, 20 Apr 2019 00:06:12 +0000
Message-ID: <59731.c485041528@nixpkgs.nixlore.dev>
In-Reply-To: <59731@nixpkgs.nixlore.dev>
References: <59731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59731#issuecomment-485041528
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does that even happen? It worked on aarch64 but not x86_64? It works fine on my laptop and desktop.

`Cookie file /var/lib/ejabberd/.erlang.cookie must be accessible by owner only`
Sounds like your `spoolDir` needs to be created as 0700 and enforced.
