From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mysql: don't run parts of mysqld.service as root
Date: Sun, 23 Jun 2019 19:27:41 +0000
Message-ID: <61589.c504779842@nixpkgs.nixlore.dev>
In-Reply-To: <61589@nixpkgs.nixlore.dev>
References: <61589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61589#issuecomment-504779842
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thorstenweber83 we have a nixos test using `services.mysql.ensure(Users,Databases)`, which didn't break after this PR, so I guess this should work :-)
