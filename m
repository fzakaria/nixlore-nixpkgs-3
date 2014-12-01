From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add mayavi Python package and its dependencies.
Date: Mon, 01 Dec 2014 23:24:32 +0000
Message-ID: <4430.c65156428@nixpkgs.nixlore.dev>
In-Reply-To: <4430@nixpkgs.nixlore.dev>
References: <4430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4430#issuecomment-65156428
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PYTHONPATH` should be set by `python` setup-hook, if you put it as `buildInput`. I'm sure other two envvars could be refactored without polluting the builder
