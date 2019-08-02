From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: wxPython: init at 4.0.6
Date: Fri, 02 Aug 2019 02:29:38 +0000
Message-ID: <64047.c517523853@nixpkgs.nixlore.dev>
In-Reply-To: <64047@nixpkgs.nixlore.dev>
References: <64047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64047#issuecomment-517523853
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped you can use the pytest testrunner, it has more options to disabling certain tests or files.

`pytest --ignore=path/to/file.py` or `-k 'not some_test_substring'`

example can be seen here https://github.com/NixOS/nixpkgs/pull/65750/commits/93ebc61ce3c7773483de65b49c8c3ebc0be74b54
