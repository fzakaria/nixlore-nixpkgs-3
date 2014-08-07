From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpodder: Update to 3.8.0
Date: Thu, 07 Aug 2014 18:02:23 +0000
Message-ID: <3486.c51508605@nixpkgs.nixlore.dev>
In-Reply-To: <3486@nixpkgs.nixlore.dev>
References: <3486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3486#issuecomment-51508605
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the error is [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/generic/wrap.sh#L29-L34).

We have to adjust the the sed command to insert the `sys.argv[0] ...` line after the doc string of the module.
