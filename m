From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psc-package: 0.3.2-pre -> 0.3.2
Date: Thu, 05 Apr 2018 20:27:51 +0000
Message-ID: <38484.c379066040@nixpkgs.nixlore.dev>
In-Reply-To: <38484@nixpkgs.nixlore.dev>
References: <38484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38484#issuecomment-379066040
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be purs added to the $PATH of `psc-package`?
```console
$ psc-package init
Initializing new project in current directory
psc-package: purs: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
```
