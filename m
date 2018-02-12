From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compile kernel with retpoline GCC support
Date: Mon, 12 Feb 2018 08:22:52 +0000
Message-ID: <34383.c364853842@nixpkgs.nixlore.dev>
In-Reply-To: <34383@nixpkgs.nixlore.dev>
References: <34383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34383#issuecomment-364853842
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested 17.09-small, to be sure:
```
$ cat /sys/devices/system/cpu/vulnerabilities/spectre_v2
Mitigation: Full generic retpoline
```
