From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixpkgs.python35Packages.pgcli` can not be installed
Date: Thu, 14 Jul 2016 09:15:13 +0000
Message-ID: <16945.c232611262@nixpkgs.nixlore.dev>
In-Reply-To: <16945@nixpkgs.nixlore.dev>
References: <16945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16945#issuecomment-232611262
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to give a fairly good reason as to why as well:

```
prompt_toolkit-1.0.0 not supported for interpreter python3.5m
```

This (in)direct dependency is not supported on Python 3.5. Note however that on master this has already been fixed.
