From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gita: init at 0.7.3
Date: Sun, 10 Feb 2019 21:47:16 +0000
Message-ID: <55533.c462177440@nixpkgs.nixlore.dev>
In-Reply-To: <55533@nixpkgs.nixlore.dev>
References: <55533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55533#issuecomment-462177440
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `python3(Packages)` as an argument and avoid using `pythonPackages.callPackage`.
Some more stuff needs to be changed but please give me until tomorrow to review this thoroughly.
