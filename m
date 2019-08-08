From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Thu, 08 Aug 2019 20:31:55 +0000
Message-ID: <65222.c519676654@nixpkgs.nixlore.dev>
In-Reply-To: <65222@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#issuecomment-519676654
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libmysql was also used before

And that naming was dropped, correct? Possibly because it was confusing. If the library is called `libmysqlclient` upstream, and Debian and Arch call it `libmysqlclient` I would suggest **if** we are renaming it we should follow suit.

What was your motivation to rename the package? Overall I do agree with the rename (or at least an alias) because everywhere I've ever seen the library is referred to as `libmysqlclient`.
