From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pykerberos, requests-kerberos, exchangelib
Date: Sat, 28 Jul 2018 00:12:31 +0000
Message-ID: <41892.c408567485@nixpkgs.nixlore.dev>
In-Reply-To: <41892@nixpkgs.nixlore.dev>
References: <41892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41892#issuecomment-408567485
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are no tests (besides one which tests against an existing Kerberos deployment), so I commented to that effect and set doCheck=false.
