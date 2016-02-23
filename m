From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spurious syntax error in config.nix
Date: Tue, 23 Feb 2016 20:15:26 +0000
Message-ID: <13384.c187884279@nixpkgs.nixlore.dev>
In-Reply-To: <13384@nixpkgs.nixlore.dev>
References: <13384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13384#issuecomment-187884279
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try just declaring your config instead of wrapping it in a function. If you replace it with `{allowUnfree=true;}` it will work. The error message is not really helpful.
