From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-registry: fix listenAddress
Date: Fri, 08 Feb 2019 12:39:46 +0000
Message-ID: <55443.c461790309@nixpkgs.nixlore.dev>
In-Reply-To: <55443@nixpkgs.nixlore.dev>
References: <55443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55443#issuecomment-461790309
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this pull request is what you expected.

Try

```
git fetch https://github.com/NixOS/nixpkgs && git rebase FETCH_HEAD
```
