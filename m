From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: collisions with backports namespace package
Date: Wed, 01 Feb 2017 14:02:59 +0000
Message-ID: <22319.c276664313@nixpkgs.nixlore.dev>
In-Reply-To: <22319@nixpkgs.nixlore.dev>
References: <22319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22319#issuecomment-276664313
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh the issue is different - the problem is setuptools namespace packages generating namespace declaring __init__.py files - now if you merge the file tree of 2 of those, both will have a __init__.py with the same content
