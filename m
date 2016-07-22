From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evilwm: init at 1.1.1 (#17104)
Date: Fri, 22 Jul 2016 17:59:42 +0000
Message-ID: <17178.c234612889@nixpkgs.nixlore.dev>
In-Reply-To: <17178@nixpkgs.nixlore.dev>
References: <17178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17178#issuecomment-234612889
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can put the manpages in a separate output by adding this

```
outputs = [ "out" "man" ];
```
