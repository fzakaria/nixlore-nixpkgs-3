From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: don't create /var/cache
Date: Mon, 10 Feb 2020 04:27:38 +0000
Message-ID: <79022.c583949985@nixpkgs.nixlore.dev>
In-Reply-To: <79022@nixpkgs.nixlore.dev>
References: <79022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79022#issuecomment-583949985
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still getting the warning 
`[/etc/tmpfiles.d/var.conf:19] Duplicate line for path "/var/cache", ignoring.`
even merged to master and using unstable.mlocate
