From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-storage-python
Date: Mon, 21 Jan 2019 02:46:40 +0000
Message-ID: <54261.r194429142@nixpkgs.nixlore.dev>
In-Reply-To: <54261@nixpkgs.nixlore.dev>
References: <54261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54261#pullrequestreview-194429142
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't see any tests for these packages so please disable the check phases with

```
doCheck = false;
```
