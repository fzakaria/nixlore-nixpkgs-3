From: "simonswine" <simonswine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot update to vault-1.2.2 on OSX
Date: Mon, 16 Sep 2019 10:07:57 +0000
Message-ID: <67995.c531715420@nixpkgs.nixlore.dev>
In-Reply-To: <67995@nixpkgs.nixlore.dev>
References: <67995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67995#issuecomment-531715420
X-GitHub-Login: simonswine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have hit this issue as well, not knowing much about the nixos golang build processes, but I was able to pull the dependencies through a go proxy with go 1.12+:

```
export GO111MODULE=on
export GOPROXY=https://goproxy.io
```
