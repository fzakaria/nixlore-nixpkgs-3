From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: support user-defined extra binds
Date: Tue, 26 May 2015 09:21:51 +0000
Message-ID: <7993.c105461240@nixpkgs.nixlore.dev>
In-Reply-To: <7993@nixpkgs.nixlore.dev>
References: <7993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7993#issuecomment-105461240
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, maybe this should just piggy-back on `fileSystems`, e.g.

```
fileSystems."/webroot".hostPath = "/home/wavewave/www";
```
