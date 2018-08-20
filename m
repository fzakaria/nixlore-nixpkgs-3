From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotier doesn't add managed routes
Date: Mon, 20 Aug 2018 14:39:19 +0000
Message-ID: <45022.c414339430@nixpkgs.nixlore.dev>
In-Reply-To: <45022@nixpkgs.nixlore.dev>
References: <45022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45022#issuecomment-414339430
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another `ip` invocation that has an absolute path hard-coded. Fixed in the above PR^
