From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd fails to start on 16.09: /var/emtpy must be owned by root and not group or world-writable
Date: Tue, 06 Sep 2016 11:51:47 +0000
Message-ID: <18358.c244927220@nixpkgs.nixlore.dev>
In-Reply-To: <18358@nixpkgs.nixlore.dev>
References: <18358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18358#issuecomment-244927220
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, here's what I have on my system:

```
$ ls /var/empty/ -la
total 4
dr-xr-xr-x 1 root root    8 Oct 31  2015 .
drwxr-xr-x 1 root root  136 Sep  4 18:58 ..
-rw------- 1 root root 1024 Oct 31  2015 .rnd
```
