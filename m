From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] credstash: add standalone Python application
Date: Mon, 10 Dec 2018 13:30:27 +0000
Message-ID: <51807.c445815499@nixpkgs.nixlore.dev>
In-Reply-To: <51807@nixpkgs.nixlore.dev>
References: <51807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51807#issuecomment-445815499
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is not clear to me is why this is even in `pythonPackages`? Isn't this only ever used on the command line nd never via Python's `import`?
