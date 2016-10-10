From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: packages for MariaDB
Date: Mon, 10 Oct 2016 15:26:37 +0000
Message-ID: <19425.c252655960@nixpkgs.nixlore.dev>
In-Reply-To: <19425@nixpkgs.nixlore.dev>
References: <19425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19425#issuecomment-252655960
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin You're right, it uses MariaDB underneath. I actually find that confusing. Since the service has a `package` option, one can easily switch between MySQL/MariaDB packages. But it is odd that the MySQL service points at MariaDB by default...
At the very least we should change the reported default to `mariadb` to make things more obvious. `mysql` is only an alias to `mariadb` after all.

Also, is it possible to have a service alias?
