From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang multilib? "clang -m32" on 64bit NixOS?
Date: Mon, 20 Mar 2017 19:40:14 +0000
Message-ID: <24136.c287874422@nixpkgs.nixlore.dev>
In-Reply-To: <24136@nixpkgs.nixlore.dev>
References: <24136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24136#issuecomment-287874422
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I'm kicking myself for not trying this earlier, but as a workaround it seems that:

```
$ nix-shell -p pkgsi686Linux.clang
```

Gets a working 32bit clang compiler on 64bit NixOS.
