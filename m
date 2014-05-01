From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pass username and password to nix-prefetch-git
Date: Thu, 01 May 2014 13:49:37 +0000
Message-ID: <2427.c41911141@nixpkgs.nixlore.dev>
In-Reply-To: <2427@nixpkgs.nixlore.dev>
References: <2427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2427#issuecomment-41911141
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused... doesn't adding username/password work or is it a secret password that you don't want to put into the builder expression?

Maybe it's possible to put username/password in a file, somewhere "safe", and use `builtins.readFile`? Will that prevent the password from getting into the nix store?
