From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] icedtea_web: 1.7.1 -> 1.7.2 (plus CVE patches)
Date: Wed, 14 Aug 2019 07:41:56 +0000
Message-ID: <66444.c521138625@nixpkgs.nixlore.dev>
In-Reply-To: <66444@nixpkgs.nixlore.dev>
References: <66444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66444#issuecomment-521138625
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a distinct change in executable names

@worldofpeace are you sure about that?

I get the following:

```
$ tree result/bin
result/bin
├── itweb-settings.sh
├── itw-modularjdk.args
├── javaws.sh
└── policyeditor.sh
```

The executable names change in version 1.8.x, but should stay the same in 1.7.2
