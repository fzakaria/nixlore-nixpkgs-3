From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Mon, 30 Mar 2015 19:22:13 +0000
Message-ID: <6952.c87798449@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-87798449
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@woehr: No ideas, sorry. Interesting, grepping for "termcap" in nixpkgs results in many like these:

```
sed -i -e "s|-ltermcap|-lncurses|" configure
```

In fact, all hits are like that. Maybe try that on ct-ng too?
