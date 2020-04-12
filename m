From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundler: 1.17.3 -> 2.1.4
Date: Sun, 12 Apr 2020 10:31:31 +0000
Message-ID: <81442.c612594328@nixpkgs.nixlore.dev>
In-Reply-To: <81442@nixpkgs.nixlore.dev>
References: <81442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81442#issuecomment-612594328
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @manveru Is it expected that we get this sudo warning from bundler when using bundlerEnv? Is there anything we can do about it?
> It seems harmless but annoying, pops up whenever you run a bundled gem executable.

I have the same issue here, I did not find any way to silence those warning. I have the feeling that's something directly in bundler that would requires some tweaks in it to silence this message.
