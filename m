From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: contributing guide: Commit message name not clear
Date: Sun, 21 Jun 2015 12:21:06 +0000
Message-ID: <8444.c113893631@nixpkgs.nixlore.dev>
In-Reply-To: <8444@nixpkgs.nixlore.dev>
References: <8444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8444#issuecomment-113893631
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to propose that we rewrite the examples from:

```
foo-pkg: init at 2.0.1
bar-pkg: update 3.0 -> 3.1.1
lala-service: add bazBaz option
tata-service: refactor config generation
```

to

```
fooPkg: init at 2.0.1
barPkg: update 3.0 -> 3.1.1
lalaService: add bazBaz option
tataService: refactor config generation
```

Which is, IMHO much clearer. I can more clearly see that there is no `-pkg` postfix after the actual package name.

If you want me to, I can write the patch myself.
