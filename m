From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: append paths from PYTHON<VERSION>PATH env var to sys.path
Date: Sat, 03 Aug 2013 13:18:22 +0000
Message-ID: <792.c22054776@nixpkgs.nixlore.dev>
In-Reply-To: <792@nixpkgs.nixlore.dev>
References: <792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/792#issuecomment-22054776
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about

```
alias mypython="PYTHONPATH=$HOMEnix-profile/lib/python2.7/site-packages python"
```

We currently have plenty of ways to create python environments, but lack documentation. I'm not sure whether (currently) adding more ways is a good idea. Other opinions? @garbas, @cillianderoiste, anybody?
