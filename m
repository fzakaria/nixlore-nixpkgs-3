From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R help.start() fails with 'invalid browser name, check options("browser").'
Date: Wed, 14 Feb 2018 18:55:06 +0000
Message-ID: <34748.c365708189@nixpkgs.nixlore.dev>
In-Reply-To: <34748@nixpkgs.nixlore.dev>
References: <34748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34748#issuecomment-365708189
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 If you want to improve the situation for users, you could file a request at the R developers, because this is just an awful user experience. We could patch R to do something intelligent and I *think* this is what Debian does, but it would be better if upstream R implemented something like if there is no browser set, use `xdg-open` on Linux.
