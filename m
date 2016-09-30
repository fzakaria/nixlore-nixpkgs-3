From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Fri, 30 Sep 2016 07:57:02 +0000
Message-ID: <15785.c250683222@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#issuecomment-250683222
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another bunch of patches. The `beancount-pygments-lexer` fails now and I don't know why. I also tried to disable the checks with `doCheck = false`, but the tests run anyways.... not sure what the issue here is ...
