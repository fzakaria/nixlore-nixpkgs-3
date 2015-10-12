From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeamSpeak 3, missing libquazip.so
Date: Mon, 12 Oct 2015 17:35:22 +0000
Message-ID: <10356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10356
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there

Being on unstable-small I get now this issue when I try to start TS3:

hyper@subi:~$ ts3client
/run/current-system/sw/bin/ts3client: error while loading shared libraries: libquazip.so: cannot open shared object file: No such file or directory
hyper@subi:~$ ts3client --version
/run/current-system/sw/bin/ts3client: error while loading shared libraries: libquazip.so: cannot open shared object file: No such file or directory
hyper@subi:~$ ls -al /run/current-system/sw/bin/ts3client
lrwxrwxrwx 1 root nixbld 83 Jan  1  1970 /run/current-system/sw/bin/ts3client -> /nix/store/7qii5fzpijkx4j8rkm5is3wjgvlklkr6-teamspeak-client-3.0.18.1/bin/ts3client

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10356
