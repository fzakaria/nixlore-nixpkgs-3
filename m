From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelldap: init at 1.4.0
Date: Sat, 09 Mar 2019 18:04:43 +0000
Message-ID: <56933.c471206963@nixpkgs.nixlore.dev>
In-Reply-To: <56933@nixpkgs.nixlore.dev>
References: <56933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56933#issuecomment-471206963
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build is failing:

```
ld: unknown option: -mmacosx-version-min=10.10
Couldn't execute ld HASCOMPILERhT0p/TESTHrUY.o -o HASCOMPILERhT0p/TESTHrUY.bundle  -mmacosx-version-min=10.10 -bundle -undefined dynamic_lookup -L/no-such-path/lib -fstack-protector-strong : Inappropriate ioctl for device at Makefile.PL line 8.
Sorry! YAML::Syck requires a compiler in order to be built.
```

@LnL7 thoughts on why it's failing?
