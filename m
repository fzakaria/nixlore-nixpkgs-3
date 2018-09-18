From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow-tensorboard-1.9.0 from master fails on start during locale setting
Date: Tue, 18 Sep 2018 09:21:21 +0000
Message-ID: <46641.c422321017@nixpkgs.nixlore.dev>
In-Reply-To: <46641@nixpkgs.nixlore.dev>
References: <46641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46641#issuecomment-422321017
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it maybe reset its environment?

```console
$ echo $LOCALE_ARCHIVE
/run/current-system/sw/lib/locale/locale-archive
```
