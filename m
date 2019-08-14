From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QSql drivers missing
Date: Wed, 14 Aug 2019 15:50:36 +0000
Message-ID: <66547.c521304689@nixpkgs.nixlore.dev>
In-Reply-To: <66547@nixpkgs.nixlore.dev>
References: <66547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66547#issuecomment-521304689
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past, we have provided extra plugins as passthru attributes of `qtbase`, so I imagine we could have something like `qtbase.qsql.oracle`, `qtbase.qsql.tds`, etc. for each plugin. Then, the user could install the plugins as needed and use them in any program.
