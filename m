From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3llo: init at 0.3.0
Date: Sat, 27 Jul 2019 11:22:43 +0000
Message-ID: <65370.c515676753@nixpkgs.nixlore.dev>
In-Reply-To: <65370@nixpkgs.nixlore.dev>
References: <65370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65370#issuecomment-515676753
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if this program self documented itself instead of erroring ungracefully when you don't set the aforementioned environment variables
```
❯ ./result/bin/3llo --help
Traceback (most recent call last):
	4: from ./result/bin/3llo:18:in `<main>'
	3: from ./result/bin/3llo:18:in `load'
	2: from /nix/store/dsqvych6dja9rvb2ar4fj914zhlwykl4-3llo-0.3.0/lib/ruby/gems/2.5.0/gems/3llo-0.3.0/bin/3llo:14:in `<top (required)>'
	1: from /nix/store/dsqvych6dja9rvb2ar4fj914zhlwykl4-3llo-0.3.0/lib/ruby/gems/2.5.0/gems/3llo-0.3.0/bin/3llo:14:in `fetch'
/nix/store/dsqvych6dja9rvb2ar4fj914zhlwykl4-3llo-0.3.0/lib/ruby/gems/2.5.0/gems/3llo-0.3.0/bin/3llo:14:in `block in <top (required)>': Have you set TRELLO_USER? (RuntimeError)
```
