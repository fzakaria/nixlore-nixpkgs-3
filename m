From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-graphical-base.nix: adding git
Date: Mon, 10 Feb 2020 16:11:38 +0000
Message-ID: <79098.c584200422@nixpkgs.nixlore.dev>
In-Reply-To: <79098@nixpkgs.nixlore.dev>
References: <79098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79098#issuecomment-584200422
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of the increased closure size is because of static linking of every Git binary: https://marc.info/?l=git&m=156028332301884&w=2
```
ncdu 1.14 ~ Use the arrow keys to navigate, press ? for help                                                                                                                                  
--- /nix/store/sgygk97cmx6wz2mr7x83spnkc5j5cg7m-git-2.21.0/libexec/git-core ------------------------------------------------------------------------------------------------------------------
                         /..
    2,9 MiB [##########]  git
    1,7 MiB [#####     ]  git-imap-send
    1,7 MiB [#####     ]  git-remote-http
    1,7 MiB [#####     ]  git-http-push
    1,7 MiB [#####     ]  git-http-fetch
    1,7 MiB [#####     ]  git-fast-import
    1,7 MiB [#####     ]  git-remote-testsvn
    1,6 MiB [#####     ]  git-daemon
    1,6 MiB [#####     ]  git-credential-cache--daemon
    1,6 MiB [#####     ]  git-http-backend
    1,6 MiB [#####     ]  git-credential-store                                                                                                                                                
    1,6 MiB [#####     ]  git-credential-cache
    1,6 MiB [#####     ]  git-sh-i18n--envsubst
    1,6 MiB [#####     ]  git-shell
  160,0 KiB [          ]  git-cvsserver
```
