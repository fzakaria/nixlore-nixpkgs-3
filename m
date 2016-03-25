From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git has an undeclared runtime dependency on ssh
Date: Fri, 25 Mar 2016 03:31:40 +0000
Message-ID: <1923.c201121628@nixpkgs.nixlore.dev>
In-Reply-To: <1923@nixpkgs.nixlore.dev>
References: <1923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1923#issuecomment-201121628
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Triage: this issue _does_ still exist on 16.03-beta:

```
$ nix-shell --pure -p git --command "git clone git@github.com:NixOS/nixpkgs.git"
Cloning into 'nixpkgs'...
error: cannot run ssh: No such file or directory
fatal: unable to fork
```
