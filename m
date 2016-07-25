From: "justinweiss" <justinweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Mon, 25 Jul 2016 02:47:57 +0000
Message-ID: <8849.c234824967@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-234824967
X-GitHub-Login: justinweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I think so -- trying to install 1.9.14, I get a:

```
error: a ‘i686-linux’ is required to build ‘/nix/store/psadbd27c471w4sjqwf3mldz1w81iyhw-wine-1.9.14.drv’, but I am a ‘x86_64-darwin’
```
