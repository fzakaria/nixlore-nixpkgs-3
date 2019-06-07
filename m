From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-redis-lock: init at 3.3.1
Date: Fri, 07 Jun 2019 06:27:18 +0000
Message-ID: <62668.c499772822@nixpkgs.nixlore.dev>
In-Reply-To: <62668@nixpkgs.nixlore.dev>
References: <62668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62668#issuecomment-499772822
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that though you've set `doCheck = true;`, it's not actually picking up any tests.

Thanks for pointing that out. The latest (squashed) push is running the tests
