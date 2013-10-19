From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sup: update to latest version
Date: Sat, 19 Oct 2013 14:01:45 +0000
Message-ID: <1071.c26650272@nixpkgs.nixlore.dev>
In-Reply-To: <1071@nixpkgs.nixlore.dev>
References: <1071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1071#issuecomment-26650272
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build for me:

```
$ git checkout origin/pr/1071
$ nix-build -A sup
error: undefined variable `rmail_sup'
```
