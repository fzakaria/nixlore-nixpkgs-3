From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3 dependency bloat
Date: Wed, 13 Jan 2016 10:54:30 +0000
Message-ID: <12333.c171253390@nixpkgs.nixlore.dev>
In-Reply-To: <12333@nixpkgs.nixlore.dev>
References: <12333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12333#issuecomment-171253390
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think separate output will help with Python modules, since nothing will reference it. It will essentially work the same way as current modules for Python 2.7 (as separate derivations) need to be specified explicitly.
