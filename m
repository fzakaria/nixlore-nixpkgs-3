From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update jflex urls, and version by the way
Date: Sun, 18 Nov 2018 23:20:19 +0000
Message-ID: <50631.c439735344@nixpkgs.nixlore.dev>
In-Reply-To: <50631@nixpkgs.nixlore.dev>
References: <50631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50631#issuecomment-439735344
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ jflex
/nix/store/nnb3g9n6n28l2zsqakd0li3bsjp5374k-jflex-1.7.0/bin/jflex: line 48: java: command not found
```

Another `makeWrapper` add java to the PATH could fix this.
