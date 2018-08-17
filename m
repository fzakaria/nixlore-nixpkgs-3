From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Fri, 17 Aug 2018 11:16:19 +0000
Message-ID: <44340.c413834468@nixpkgs.nixlore.dev>
In-Reply-To: <44340@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#issuecomment-413834468
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk I have squashed. Also, I can't get the test passing on `master` so I can't really do anything until I do that. 

```
uname -a
Linux ip-10-0-4-156.us-east-2.compute.internal 4.14.32 #1-NixOS SMP Sat Mar 31 16:10:43 UTC 2018 x86_64 GNU/Linux

nix-build nixos/tests/elk.nix
```

This fails to connect to elasticsearch. It seems that elasticsearch has failed to start but I can't work out how to debug in order to find out why.
