From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.locustio: use flask 0.10.1 instead of 0.12 which broke tests.
Date: Fri, 28 Jul 2017 12:36:17 +0000
Message-ID: <27712.c318640692@nixpkgs.nixlore.dev>
In-Reply-To: <27712@nixpkgs.nixlore.dev>
References: <27712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27712#issuecomment-318640692
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh so I think you're right it's probably better to fix it upstream as I tried `git checkout v0.7.2; make test` and reproduced the issue with Flask-0.12. I'll file an issue then.
But meanwhile should the pkg stay broken on 17.03 ?
