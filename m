From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmrig-proxy: init at 2.5.2
Date: Tue, 10 Apr 2018 14:44:25 +0000
Message-ID: <38669.c380126973@nixpkgs.nixlore.dev>
In-Reply-To: <38669@nixpkgs.nixlore.dev>
References: <38669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38669#issuecomment-380126973
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ xmrig-proxy
unable to open /nix/store/w8rv7q5kcgv3cxrrbdm1xw27rs1zlycb-xmrig-proxy-2.5.2/bin/config.json: no such file or directory
No pool URL supplied. Exiting.
```

Should be maybe changed to just `config.json` since the nix store is readonly.
