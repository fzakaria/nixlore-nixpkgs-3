From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tformula: init at 0.3.1
Date: Thu, 24 Dec 2026 16:54:44 +0000
Message-ID: <601770.c8040192120@nixpkgs.nixlore.dev>
In-Reply-To: <601770@nixpkgs.nixlore.dev>
References: <601770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601770#issuecomment-8040192120
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even without codex I got this:
```sh
$ for i in {1..10}; do tformula -- echo test; done
tformula: Data error
tformula: Data error
tformula: Data error
tformula: Data error
test
test
tformula: Data error
tformula: Data error
tformula: Data error
test
```
