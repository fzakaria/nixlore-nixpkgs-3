From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.salmon-mail: 3.1.1 -> 3.2.0
Date: Wed, 01 Apr 2020 19:13:17 +0000
Message-ID: <82166.c607439425@nixpkgs.nixlore.dev>
In-Reply-To: <82166@nixpkgs.nixlore.dev>
References: <82166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82166#issuecomment-607439425
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I still don't understand why the build works for me if it's not supposed to. I ran nixpkgs review and it shows all good:

```
$ nixpkgs-review pr 82166
...
2 package built:
python37Packages.salmon-mail python38Packages.salmon-mail
```

Could you share the explicit command that you use to reproduce the build failure? I want to understand what I'm doing wrong here if this is not supposed to build fine on Linux.
