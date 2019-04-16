From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-mac: 26.1 -> 26.2
Date: Tue, 16 Apr 2019 22:07:14 +0000
Message-ID: <59741.c483861983@nixpkgs.nixlore.dev>
In-Reply-To: <59741@nixpkgs.nixlore.dev>
References: <59741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59741#issuecomment-483861983
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be the same emacs macport: https://bitbucket.org/mituharu/emacs-mac/
> We might want to switch to bitbucket as our upstream, should be more stable.

The Bitbucket has some differences from the tar ball release. I get this error when trying ```https://bitbucket.org/mituharu/emacs-mac/get/emacs-26.2-mac-7.6.tar.gz```:

```
setting SOURCE_DATE_EPOCH to timestamp 1555222666 of file emacs-26.2/test/src/xml-tests.el
patching sources
applying patch /nix/store/5c40xq6xbh7sii2rfxabhliqdslsdcfz-clean-env.patch
patching file src/Makefile.in
Hunk #1 succeeded at 542 (offset 7 lines).
/nix/store/zxlhxc5bfzl8h2x9jvg9wjpwikanngv6-stdenv-darwin/setup: line 105: patch-mac: No such file or directory
builder for '/nix/store/c7ff5ml24snl0y8h2s5qsdy0mbdnyg4w-emacs-mac-26.2-7.6.drv' failed with exit code 1
```
