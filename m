From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nix-run and myEnvRun
Date: Sat, 15 Mar 2014 00:16:48 +0000
Message-ID: <1019.c37709641@nixpkgs.nixlore.dev>
In-Reply-To: <1019@nixpkgs.nixlore.dev>
References: <1019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1019#issuecomment-37709641
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we now have `nix-shell -p`, e.g.

```
$ nix-shell -p hello --command hello
Hello, world!
```

Doesn't that remove the need for this function?
