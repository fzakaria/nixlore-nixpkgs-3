From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pygobject3 introspection typelib not found
Date: Fri, 11 Jan 2019 08:54:27 +0000
Message-ID: <45662.c453436519@nixpkgs.nixlore.dev>
In-Reply-To: <45662@nixpkgs.nixlore.dev>
References: <45662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45662#issuecomment-453436519
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We cannot hard-code any paths to `pygobject` because we do not know which typelibs will the user want

So if I want `graph-tool` to work (which fails because of `pygobject`), the right thing to do would be to hardcode the libraries in `graph-tool`?
