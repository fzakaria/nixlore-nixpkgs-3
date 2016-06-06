From: "epipping" <epipping@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs 24.5 fails to build on OS X El Capitan
Date: Mon, 06 Jun 2016 15:49:17 +0000
Message-ID: <10247.c224000824@nixpkgs.nixlore.dev>
In-Reply-To: <10247@nixpkgs.nixlore.dev>
References: <10247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10247#issuecomment-224000824
X-GitHub-Login: epipping
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for me.

```
% uname -v
Darwin Kernel Version 15.6.0: Tue May 17 20:05:28 PDT 2016; root:xnu-3248.60.3~4/RELEASE_X86_64
% which emacs
.../.nix-profile/bin/emacs
% emacs --version
GNU Emacs 24.5.2
Copyright (C) 2015 Free Software Foundation, Inc.
GNU Emacs comes with ABSOLUTELY NO WARRANTY.
You may redistribute copies of Emacs
under the terms of the GNU General Public License.
For more information about these matters, see the file named COPYING.
% 
```
