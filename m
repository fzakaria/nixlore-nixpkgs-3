From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmus is broken
Date: Sun, 06 Aug 2017 18:34:04 +0000
Message-ID: <27966.c320524121@nixpkgs.nixlore.dev>
In-Reply-To: <27966@nixpkgs.nixlore.dev>
References: <27966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27966#issuecomment-320524121
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However I only can get it to work by doing:
```
mkdir ~/.cmus; echo 'set output_plugin=alsa' > ~/.cmus/rc
```
as listed here: https://bugs.archlinux.org/task/46447
