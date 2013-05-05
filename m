From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyder: new package
Date: Sun, 05 May 2013 12:33:21 +0000
Message-ID: <502.c17451078@nixpkgs.nixlore.dev>
In-Reply-To: <502@nixpkgs.nixlore.dev>
References: <502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502#issuecomment-17451078
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WTF just happened!? I built and ran this just fine but now suddenly I get this error when running spyder:

```
Cannot mix incompatible Qt library (version 0x40803) with this library (version 0x40804)
Aborted
```

Building it again doesn't fix it. What kind of impurity is this? I noticed Qt was upgraded to 4.8.4 recently, but if spyder/pyside depends on Qt,  why doesn't it get rebuilt?
