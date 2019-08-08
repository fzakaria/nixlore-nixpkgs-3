From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mariadb: update packages
Date: Thu, 08 Aug 2019 00:21:55 +0000
Message-ID: <65222.r272219706@nixpkgs.nixlore.dev>
In-Reply-To: <65222@nixpkgs.nixlore.dev>
References: <65222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65222#pullrequestreview-272219706
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

If we're renaming the package to `libmysql` I think the directory structure should reflect that. I might even suggest putting a `libmysql` folder alongside `mariadb`.

Speaking of which, why are we renaming it to `libmysql`? Upstream, Debian, and Arch all call it `libmysqlclient`.

We're getting closer to `19.09` and this change will almost certainly cause some minor breakage. Do we feel like we have enough breathing room to deal with any problems that might come up from this PR? Given past history I would say we have just under 2 months... so I think that is enough time.
