From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.systemFilepath test failure on OSX 10.9.4
Date: Fri, 08 Aug 2014 22:27:24 +0000
Message-ID: <3354.c51664801@nixpkgs.nixlore.dev>
In-Reply-To: <3354@nixpkgs.nixlore.dev>
References: <3354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3354#issuecomment-51664801
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, the error message

```
usage: readlink [-n] [file ...]
readlink: illegal option -- f
```

signifies that the test suite makes incorrect assumptions about the flags supported by the readlink utility. I would report that upstream.
