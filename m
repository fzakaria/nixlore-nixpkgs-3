From: "leira" <leira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Clojure's_maven_cache_.m2_folder_is_under_$HOME/=E2=80=99=3F?= =?utf-8?q?=E2=80=99_folder?=
Date: Thu, 05 Dec 2019 02:46:58 +0000
Message-ID: <75011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75011
X-GitHub-Login: leira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I use Nix under Debian. I installed clojure through `nix-shell -p clojure`. clj successfully started the repl after downloaded some poms from maven. Then I found there is a folder named ‘?’ created under my $HOME. The maven cache .m2 is under this ‘?’ folder. I tried leiningen, it is the same. I suppose it should be a Java related issue rather than Clojure. But I’m not so familiar with Java to verify it. Is it normal to have .m2 under $HOME/’?’ ?

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p clojure`
2. run `clj`

**Expected behavior**
After running clj REPL, a .m2 folder is expected to be created under $HOME

**Screenshots**
![Screenshot from 2019-12-04 18-40-35](https://user-images.githubusercontent.com/39118/70199367-54c8c180-16c6-11ea-9cc7-d3c64a4cf619.png)

**Additional context**
I was running Nix under Debian.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75011
