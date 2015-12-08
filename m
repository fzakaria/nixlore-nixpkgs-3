From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redmine service fails to start
Date: Tue, 08 Dec 2015 23:34:46 +0000
Message-ID: <11560.c163056820@nixpkgs.nixlore.dev>
In-Reply-To: <11560@nixpkgs.nixlore.dev>
References: <11560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11560#issuecomment-163056820
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not only that but it also doesn't manage to load `bundler/setup`. Can you take a look at the unit and it's working directory ? I suspect it's running under `/nix/store/w337k0r0r0n73dfgnbj9xn3cjvkvvc77-redmine-2.5.2/share/redmine`
