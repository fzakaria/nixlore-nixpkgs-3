From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby-1.9.3 and bundler install issues
Date: Tue, 03 Mar 2015 01:14:30 +0000
Message-ID: <6577.c76867351@nixpkgs.nixlore.dev>
In-Reply-To: <6577@nixpkgs.nixlore.dev>
References: <6577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6577#issuecomment-76867351
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I am not mistaken, Python libraries use `python3.3`, `python3.4` or `python2.7` prepended to their module names. Seems to be the case with both lua and python that they do `$langname$langver-$module-$modulever` as their naming scheme, however the languages themselves are `$langname-$langver` in lua and `$langname$majorver-$langver` in python.
