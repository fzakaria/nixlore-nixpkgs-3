From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added gpodder package
Date: Mon, 21 Jul 2014 16:03:52 +0000
Message-ID: <3327.c49625936@nixpkgs.nixlore.dev>
In-Reply-To: <3327@nixpkgs.nixlore.dev>
References: <3327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3327#issuecomment-49625936
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is, if I don't override the install phase, I get

```
Missing file: share/applications/gpodder.desktop

If you want to install, use "make install" instead of using
setup.py directly. See the README file for more information.
```
