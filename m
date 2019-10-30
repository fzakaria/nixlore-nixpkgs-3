From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deeptools: init at 3.3.1
Date: Wed, 30 Oct 2019 22:14:40 +0000
Message-ID: <70995.c548135575@nixpkgs.nixlore.dev>
In-Reply-To: <70995@nixpkgs.nixlore.dev>
References: <70995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70995#issuecomment-548135575
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, since you're only referencing pythonPackages, I would be fine with a top-level `with python.pkgs;` but if you also needed native inputs, then I would do something very similar to what you did. Since you already did a lot of tedious work, I would say just keep as is. (at least for python.pkgs usage)
