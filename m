From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to import xapian bindings in python.
Date: Tue, 31 Mar 2015 17:49:28 +0000
Message-ID: <7105.c88186331@nixpkgs.nixlore.dev>
In-Reply-To: <7105@nixpkgs.nixlore.dev>
References: <7105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7105#issuecomment-88186331
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because Python modules don't pollute the global `PYTHONPATH`. We'll have to document this better and provide instructions how to proceed from here on.
