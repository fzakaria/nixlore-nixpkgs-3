From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cannot run stack setup on fresh install
Date: Sat, 23 Jan 2016 06:32:49 +0000
Message-ID: <12564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12564
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I install NixOs in my virtualbox (i am using mac osx).

I install stack and gnumake then try to run stack setup until i got the following error:

Configuring GHC ...Running /tmp/stack-setup6107/ghc-7.10.3/configure --prefix=/home/rizimain/.stack/programs/x86_64-linux/ghc-7.10.3/ exited with ExitFailure 1
checking for path to top of build tree... 
/tmp/stack-setup6107/ghc-7.10.3/configure: utils/ghc-pwd/dist-install/build/tmp/ghc-pwd-bindist: /bin/bash: bad interpreter: No such file or directory
configure: error: cannot determine current directory

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12564
