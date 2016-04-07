From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: `chktex` cannot find its configuration file
Date: Thu, 07 Apr 2016 21:55:07 +0000
Message-ID: <10377.c207106639@nixpkgs.nixlore.dev>
In-Reply-To: <10377@nixpkgs.nixlore.dev>
References: <10377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10377#issuecomment-207106639
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to use `chktex` on `emacs` because it does not accept the option `--verbosity=0`. In the command line I get:

```
$ chktex --verbosity=0
chktex: WARNING -- Could not find global resource file.
chktex: ERROR -- Illegal verbosity level.
```

Is it related to this issue, or should I report a new issue?
