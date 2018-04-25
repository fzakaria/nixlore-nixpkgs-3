From: "Mounium" <Mounium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jmol init, pymol -> 2.1.0 and tidied up all-packages.nix
Date: Wed, 25 Apr 2018 20:48:12 +0000
Message-ID: <37855.c384428906@nixpkgs.nixlore.dev>
In-Reply-To: <37855@nixpkgs.nixlore.dev>
References: <37855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37855#issuecomment-384428906
X-GitHub-Login: Mounium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer 
```
bin/jmol: line 20: /bin/ls: No such file or directory
bin/jmol: line 21: /usr/bin/expr: No such file or directory
bin/jmol: line 22: /usr/bin/expr: No such file or directory
bin/jmol: line 25: /usr/bin/dirname: No such file or directory
```
I got this error while executing the jmol symlink, solved by using patched original initiation script.

I also rebased branch, so there won't be two jmol lines in all-packages.nix
