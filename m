From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeamSpeak 3, missing libquazip.so
Date: Tue, 13 Oct 2015 07:36:37 +0000
Message-ID: <10356.c147630824@nixpkgs.nixlore.dev>
In-Reply-To: <10356@nixpkgs.nixlore.dev>
References: <10356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10356#issuecomment-147630824
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau Just tried that, results in:

```
$ ./result/bin/ts3client
./result/bin/ts3client: symbol lookup error: ./result/bin/ts3client: undefined symbol: _ZN9QMetaType22registerNormalizedTypeERK10QByteArrayPFvPvEPFS3_S3_PKvEi6QFlagsINS_8TypeFlagEEPK11QMetaObject
```
