From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysdig: segfaults
Date: Fri, 03 Mar 2017 10:46:20 +0000
Message-ID: <23404.c283923434@nixpkgs.nixlore.dev>
In-Reply-To: <23404@nixpkgs.nixlore.dev>
References: <23404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23404#issuecomment-283923434
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately yes:

```
[markus@nixos]$ sysdig --version
sysdig version 0.15.0

[markus@nixos]$ sudo sysdig
Segmentation fault
```

```
[markus@nixos]$ cat /proc/version
Linux version 4.9.11 (nixbld@localhost) (gcc version 5.4.0 (GCC) ) #1-NixOS SMP Sat Feb 18 14:11:56 UTC 2017
```
