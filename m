From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: purescript failing to build
Date: Wed, 06 Mar 2019 10:43:25 +0000
Message-ID: <53597.c470059613@nixpkgs.nixlore.dev>
In-Reply-To: <53597@nixpkgs.nixlore.dev>
References: <53597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53597#issuecomment-470059613
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone reported that issue upstream? It seems like the best solution to fix this issue is to get a new `purescript` release that actually supports recent versions of `base` and `aeson`. There are other outdated dependencies that should be fixed, too. According to http://packdeps.haskellers.com/feed?needle=exact:purescript:

![image](https://user-images.githubusercontent.com/28323/53875537-fe2e3a00-4004-11e9-80b3-40549c09d5d9.png)
