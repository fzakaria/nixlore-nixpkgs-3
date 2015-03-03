From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript bump
Date: Tue, 03 Mar 2015 06:00:55 +0000
Message-ID: <6637.c76891917@nixpkgs.nixlore.dev>
In-Reply-To: <6637@nixpkgs.nixlore.dev>
References: <6637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6637#issuecomment-76891917
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fault. `nox-review` is broken here.

`nix-env` gives the following error:
```
Configuring purescript-0.6.8...
Setup: At least the following dependencies are missing:
transformers >=0.4.0 && <0.5, utf8-string ==1.*
```
