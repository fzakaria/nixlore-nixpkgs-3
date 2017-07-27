From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Thu, 27 Jul 2017 12:13:14 +0000
Message-ID: <27224.c318344435@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#issuecomment-318344435
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel: Maybe it's a good idea to use the following one-liner to rewrite the author to @vandenoever:
```shell
git filter-branch --env-filter 'export GIT_AUTHOR_NAME="Jos van den Oever" GIT_AUTHOR_EMAIL="jos@vandenoever.info"' master..HEAD
```
