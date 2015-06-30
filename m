From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: give output a nicer name
Date: Tue, 30 Jun 2015 14:03:05 +0000
Message-ID: <5521.c117196403@nixpkgs.nixlore.dev>
In-Reply-To: <5521@nixpkgs.nixlore.dev>
References: <5521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5521#issuecomment-117196403
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails on typical fetchgitPrivate use:

```
error: while evaluating the attribute 'src' of the derivation "mypackage" at ...
while evaluating the derivation attribute 'name' at .../build-support/fetchgit/default.nix:46:10:
while evaluating 'urlToName' at .../build-support/fetchgit/default.nix:2:20, called from .../build-support/fetchgit/default.nix:17:10:
invalid file name 'git@server:repo.git'
```
