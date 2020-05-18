From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clj-kondo: 2020.04.05 -> 2020.06.12
Date: Mon, 18 May 2020 15:07:14 +0000
Message-ID: <86592.c630245550@nixpkgs.nixlore.dev>
In-Reply-To: <86592@nixpkgs.nixlore.dev>
References: <86592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86592#issuecomment-630245550
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hlolli I took a look to #86244 , but it is massive and I'm lost, I'll need some help to understand what is going on. If I'm not mistaken, what you you want to do is something like 
```nix
graalvm.withLanguages [ llvm python]
``` 
then you have access to python and llvm to build your graalvm application, is that right?

I'm also a bit confused about what you mean by separating graaljs/fastr... from core graalvm, I thought that they were already separated, or at least looks like graalvm project offers different download per component.

This conversation is off-topic for this PR, I think we should continue on other place.
