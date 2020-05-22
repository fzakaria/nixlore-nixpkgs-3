From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GitHub Actions: check editorconfig in PRs
Date: Fri, 22 May 2020 08:29:06 +0000
Message-ID: <87853.c632568853@nixpkgs.nixlore.dev>
In-Reply-To: <87853@nixpkgs.nixlore.dev>
References: <87853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-632568853
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just tested it in https://github.com/NixOS/nixpkgs/pull/88594

This is the error message:

```
default.nix:
	27: Trailing whitespace

1 errors found
##[error]Process completed with exit code 1.
```

We maybe could rename it from `check editorconfig` to `check codingstyle based on editorconfig` to make it a bit more clearer as well as add a command to locally reproduce this error. Apart from that the error message looks understandable to me.
