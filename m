From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable channels have not been updated in over 10 days
Date: Thu, 27 Dec 2018 13:55:32 +0000
Message-ID: <52929.c450154852@nixpkgs.nixlore.dev>
In-Reply-To: <52929@nixpkgs.nixlore.dev>
References: <52929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52929#issuecomment-450154852
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some failures on `nixos-unstable` are more mysterious: https://hydra.nixos.org/build/86233229 ran all tests successfully (all green) but failed a depend installer test (https://hydra.nixos.org/build/86233229/nixlog/34). However, looking at the log of the test it is unclear why the test even failed. Every test within succeeded with `exit status 0`. Any ideas what goes wrong here?
