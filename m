From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm: cannot login
Date: Mon, 09 Jul 2018 05:14:59 +0000
Message-ID: <43241.c403361985@nixpkgs.nixlore.dev>
In-Reply-To: <43241@nixpkgs.nixlore.dev>
References: <43241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43241#issuecomment-403361985
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a VT, try this as root:

```sh
rm -rf /var/lib/sddm/*
```
