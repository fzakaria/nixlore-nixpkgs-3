From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rarcrack: init at 0.2
Date: Wed, 20 Jan 2016 19:56:14 +0000
Message-ID: <12491.c173341478@nixpkgs.nixlore.dev>
In-Reply-To: <12491@nixpkgs.nixlore.dev>
References: <12491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12491#issuecomment-173341478
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it needs `file` as a dependency, i added it but it don't work. file alone works.

```
[davidak@nixos:~/Downloads]$ file test.rar 
test.rar: RAR archive data, vf,

[davidak@nixos:~/Downloads]$ rarcrack test.rar 
RarCrack! 0.2 by David Zoltan Kedves (kedazo@gmail.com)

INFO: detected file type: 
ERROR: Couldn't detect archive type
```

it works when you set type manually. (on NixOS)
