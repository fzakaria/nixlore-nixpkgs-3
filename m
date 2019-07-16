From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling plymouth hides ZFS password prompt
Date: Tue, 16 Jul 2019 19:51:13 +0000
Message-ID: <44965.c511960586@nixpkgs.nixlore.dev>
In-Reply-To: <44965@nixpkgs.nixlore.dev>
References: <44965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44965#issuecomment-511960586
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 solutions for this:
1: https://wiki.ubuntu.com/Plymouth#A.22plymouth_ask-for-password.22
2:
 ```
[root@amd-nixos:~]# plymouth --help
  show-splash        Tell daemon to show splash screen
  hide-splash        Tell daemon to hide splash screen
```
you can just hide/show the splash, to let the text console prompt things
