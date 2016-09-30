From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fava: init at 1.0
Date: Fri, 30 Sep 2016 20:04:21 +0000
Message-ID: <15785.c250839244@nixpkgs.nixlore.dev>
In-Reply-To: <15785@nixpkgs.nixlore.dev>
References: <15785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15785#issuecomment-250839244
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

those files seems to be not included in the package:

```
$ cd /nix/store/6873wpyyz4rxj3m2w1s91x7gjh8hhvds-fava-0.3.0/lib/python3.5/site-packages/fava
$ find static
static
static/images
static/images/favicon.ico
```
