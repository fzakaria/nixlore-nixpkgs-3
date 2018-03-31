From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frescobaldi: 2.0.16 -> 3.0.0; fix build
Date: Sat, 31 Mar 2018 11:14:12 +0000
Message-ID: <38028.c377685558@nixpkgs.nixlore.dev>
In-Reply-To: <38028@nixpkgs.nixlore.dev>
References: <38028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38028#issuecomment-377685558
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh @jtojnar @dotlambda thanks a lot for elaborting. As two python maintainers are now in favor of injecting `pythonPackages` into the expression for building `frescobaldi`, I'll change it for now (if some folks would change their minds, we can change it later), as this is still relevant for 18.03
