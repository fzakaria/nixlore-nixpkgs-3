From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins package breaks nix-shell
Date: Thu, 09 Jun 2016 11:55:01 +0000
Message-ID: <14137.c224873453@nixpkgs.nixlore.dev>
In-Reply-To: <14137@nixpkgs.nixlore.dev>
References: <14137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14137#issuecomment-224873453
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder why this has been closed. The problem still remains:

```
$ nix-shell -p jenkins
bash: PK: command not found
```

That is on OSX but I assume the problem is going to be the same on NixOS/Linux. Could someone please verify and then re-open this?
