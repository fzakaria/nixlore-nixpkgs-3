From: "oleks" <oleks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular: Unable to open (Drawing|Annotating)Tools XML
Date: Sun, 11 Feb 2018 11:01:31 +0000
Message-ID: <34837.c364742671@nixpkgs.nixlore.dev>
In-Reply-To: <34837@nixpkgs.nixlore.dev>
References: <34837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34837#issuecomment-364742671
X-GitHub-Login: oleks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetching a `tools.xml` from Okular source, and placing it under `$HOME/.local/share/okular` works, but the tool icons don't show with the following message on standard error:
```
Illegal icon group:  7
```
