From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Upgrading_to_git-MASTER_on_Mac_OS_X_gives_me_"unknown_pre-build?= =?utf-8?q?_hook_command_=E2=80=98=E2=80=99"?=
Date: Fri, 11 Dec 2015 11:58:58 +0000
Message-ID: <11632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11632
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to upgrade to git-MASTER, I get this:

```
...
  /nix/store/ig6dlpar68fm3274kfdvxh4f74lvxfds-python2.7-Pygments-2.0.2.drv
building path(s) ‘/nix/store/jpxrfhxwrw1vjw5qjkbr84sdq2hvwcpd-stdenv-darwin-boot-0’
error: unknown pre-build hook command ‘’
```

(I have nix itself from a MASTER build a few weeks ago, but can't upgrade that because of #11456.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11632
