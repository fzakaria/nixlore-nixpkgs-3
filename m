From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql.initialScript appears to be broken
Date: Fri, 10 Feb 2017 14:21:36 +0000
Message-ID: <5227.c278952908@nixpkgs.nixlore.dev>
In-Reply-To: <5227@nixpkgs.nixlore.dev>
References: <5227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5227#issuecomment-278952908
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My wondering of why my included script is never invoked lead me here.

So is this still a problem?
Can you check the mysql module if the option is actually used anywhere? Sometimes options are forgotten in the implementation of a module.
