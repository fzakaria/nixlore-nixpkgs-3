From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Build QGIS and dependencies on darwin
Date: Wed, 21 Mar 2018 01:29:39 +0000
Message-ID: <36902.c374811278@nixpkgs.nixlore.dev>
In-Reply-To: <36902@nixpkgs.nixlore.dev>
References: <36902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36902#issuecomment-374811278
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a shitton of messages like this during the build, but they don't appear to be fatal:

```
Error: /nix/store/qhs4rapnq2nx43clsnls3ybllag0qyhc-Libsystem-osx-10.11.6/include/stdio.h:279: Syntax error at '__attribute__'
Error: /nix/store/qhs4rapnq2nx43clsnls3ybllag0qyhc-Libsystem-osx-10.11.6/include/stdio.h:279: Syntax error at 'i1'
Error: /nix/store/qhs4rapnq2nx43clsnls3ybllag0qyhc-Libsystem-osx-10.11.6/include/stdio.h:280: Syntax error at '__attribute__'
Error: /nix/store/qhs4rapnq2nx43clsnls3ybllag0qyhc-Libsystem-osx-10.11.6/include/stdio.h:280: Syntax error at 'i2'
```
