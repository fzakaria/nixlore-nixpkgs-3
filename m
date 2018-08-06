From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/activation: Identifies the snippet that failed
Date: Mon, 06 Aug 2018 01:26:05 +0000
Message-ID: <44526.c410564721@nixpkgs.nixlore.dev>
In-Reply-To: <44526@nixpkgs.nixlore.dev>
References: <44526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44526#issuecomment-410564721
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternate suggestion for the output-to-snippet mapping: Prepend the snippet name to every message:

```
activating the configuration...
[etc] setting up /etc...
[foophase] Hello there
setting up tmpfiles
```
