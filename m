From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql.initialScript appears to be broken
Date: Tue, 09 Jan 2018 18:35:07 +0000
Message-ID: <5227.c356373815@nixpkgs.nixlore.dev>
In-Reply-To: <5227@nixpkgs.nixlore.dev>
References: <5227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5227#issuecomment-356373815
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quickest solution, imo, is as I said above:

> I think the SQL commands involving `initialDatabases` should surround `${database.name}` with backticks.

**Edit**: I could submit a PR this weekend, if desired.
