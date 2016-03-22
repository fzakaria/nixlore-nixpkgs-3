From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd Capabilities issue
Date: Tue, 22 Mar 2016 20:42:05 +0000
Message-ID: <11184.c200014163@nixpkgs.nixlore.dev>
In-Reply-To: <11184@nixpkgs.nixlore.dev>
References: <11184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11184#issuecomment-200014163
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't it be `=+ep`? Maybe I'm just failing at reading, but my interpretation of the docs is that the `+` operator must be followed by one or more flags, whereas `=` is an operator.
