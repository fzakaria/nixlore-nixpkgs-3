From: "y0no" <y0no@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.patator: init at 0.7
Date: Tue, 06 Feb 2018 14:02:45 +0000
Message-ID: <34642.c363430922@nixpkgs.nixlore.dev>
In-Reply-To: <34642@nixpkgs.nixlore.dev>
References: <34642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34642#issuecomment-363430922
X-GitHub-Login: y0no
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ajpy, patator doesn't seems to got tests.
Concerning mysqlclient, it's like cx_Oracle, we need a database to run the tests.
Finally, I have fixed the tests for IPy. As you mentionned, the tests are run with nose.
