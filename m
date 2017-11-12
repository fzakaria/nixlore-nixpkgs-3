From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incorrect hostname --fqdn
Date: Sun, 12 Nov 2017 19:12:35 +0000
Message-ID: <10183.c343759633@nixpkgs.nixlore.dev>
In-Reply-To: <10183@nixpkgs.nixlore.dev>
References: <10183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10183#issuecomment-343759633
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Oh, I don't have a domain set:

```
[chronos@yegatool:~]$ hostname --domain

```

@florianjacob tested it with a domain and it seems to be fixed. I assume this is fallout from #1248.
