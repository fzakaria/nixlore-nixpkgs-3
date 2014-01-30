From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oraclejdk7: add missing dependencies
Date: Thu, 30 Jan 2014 18:08:59 +0000
Message-ID: <1636.c33715225@nixpkgs.nixlore.dev>
In-Reply-To: <1636@nixpkgs.nixlore.dev>
References: <1636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1636#issuecomment-33715225
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I just noticed that there seems to be something wrong with these changes:

```
java: relocation error: java: symbol , version GLIBC_2.2.5 not defined in file libc.so.6 with link time reference
```

Does anyone know what could be the cause of this?
