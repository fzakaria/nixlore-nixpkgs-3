From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to customize modules available to virtualenv
Date: Thu, 17 Jan 2013 22:24:59 +0000
Message-ID: <66.c12395170@nixpkgs.nixlore.dev>
In-Reply-To: <66@nixpkgs.nixlore.dev>
References: <66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66#issuecomment-12395170
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, with the setup above, pip will recognize packages installed in the profile:

$ pip install lxml  
Requirement already satisfied (use --upgrade to upgrade): lxml in /nix/store/5rckb6afw3cinsrlvjllzqzyk4wmanga-python-lxml-2.2.2/lib/python2.7/site-packages/lxml-2.2.2-py2.7-linux-x86_64.egg
