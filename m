From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.psycopg2cffi: init at 2.8.1
Date: Tue, 07 Apr 2020 09:30:37 +0000
Message-ID: <84466.c610281341@nixpkgs.nixlore.dev>
In-Reply-To: <84466@nixpkgs.nixlore.dev>
References: <84466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84466#issuecomment-610281341
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> undefined variable 'cffi'
> ```
My bad, added now. I forgot hydra doesn't compile with pypy by default so this is supposedly mergeable now.
