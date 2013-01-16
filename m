From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Wed, 16 Jan 2013 16:11:24 +0000
Message-ID: <66.c12325632@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-12325632
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested this, but if I understand correctly --no-site-packages has become the default and now you can optionally pass --system-site-packages to explicitly use packages outside the virtualenv:

According to the change log for 1.7 http://pypi.python.org/pypi/virtualenv
