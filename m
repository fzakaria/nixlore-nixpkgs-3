From: "a12l" <a12l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [git] pick `ssh` from `$PATH` instead of hardcoding our own (less featureful) one
Date: Fri, 24 Jul 2020 17:25:18 +0000
Message-ID: <58132.c663647110@nixpkgs.nixlore.dev>
In-Reply-To: <58132@nixpkgs.nixlore.dev>
References: <58132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58132#issuecomment-663647110
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it's the same problem. But when I try to clone my GH fork of Nixpkgs with the command `git clone git@github.com:inquisitiv3/nixpkgs.git` I get the error message

```
Cloning into 'nixpkgs'...
/etc/crypto-policies/back-ends/openssh.config: line 3: Bad configuration option: gssapikexalgorithms
/etc/crypto-policies/back-ends/openssh.config: terminating, 1 bad configuration options
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

I'm running a Fedora 32 system now.
