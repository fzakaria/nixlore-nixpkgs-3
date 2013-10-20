From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update QtCreator to 2.8.1, add Qt 5.1.1 and QtSDK
Date: Sun, 20 Oct 2013 20:13:20 +0000
Message-ID: <1082.c26681484@nixpkgs.nixlore.dev>
In-Reply-To: <1082@nixpkgs.nixlore.dev>
References: <1082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1082#issuecomment-26681484
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested qtcreator and qt5SDK. Works great.

But qt4SDK fails to evaluate:

```
$ nix-build -A qt4SDK
error: attribute `version' missing
(use `--show-trace' to show detailed location information)
```
