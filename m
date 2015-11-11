From: "zhou13" <zhou13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-nox is too old
Date: Wed, 11 Nov 2015 04:57:36 +0000
Message-ID: <10618.c155664623@nixpkgs.nixlore.dev>
In-Reply-To: <10618@nixpkgs.nixlore.dev>
References: <10618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10618#issuecomment-155664623
X-GitHub-Login: zhou13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the naming convension is as same as ubuntu in vim-nox, then I think there is something wrong here. We have the following from [1]:

```
  Many new features have been added: multi level undo, syntax
 highlighting, command line history, on-line help, filename
 completion, block operations, folding, Unicode support, etc.
 .
 This package contains a version of vim compiled with support for
 scripting with Lua, Perl, Python, Ruby, and Tcl but no GUI.
```

Furthermore, I do not think think `vim_configurable` can be  configured to disable GUI as the GUI dependency is hard coded.

[1] https://launchpad.net/ubuntu/trusty/+package/vim-nox
