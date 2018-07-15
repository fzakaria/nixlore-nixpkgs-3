From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail --help doesn't work
Date: Sun, 15 Jul 2018 13:29:09 +0000
Message-ID: <43487.c405092179@nixpkgs.nixlore.dev>
In-Reply-To: <43487@nixpkgs.nixlore.dev>
References: <43487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43487#issuecomment-405092179
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for writing the module. I just need to figure out how to run modules from `master` on my stable configuration, which was documented recently. 

```
stat("/run", {st_mode=S_IFDIR|0755, st_size=720, ...}) = 0
stat("/run/firejail", 0x7ffecac10340)   = -1 ENOENT (No such file or directory)
stat("/run/firejail", 0x7ffecac10000)   = -1 ENOENT (No such file or directory)
mkdir("/run/firejail", 0755)            = -1 EACCES (Permission denied)
```
