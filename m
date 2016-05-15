From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Sun, 15 May 2016 04:16:53 +0000
Message-ID: <14680.c219265395@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-219265395
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nickjanus looks to me like the only relevant info in the output is

> mount: / not mounted or bad option
>        In some cases useful info is found in syslog - try
>        dmesg | tail or so.
> rm: cannot remove '/var/setuid-wrappers': Device or resource busy

Almost all the other output is locale warnings which doesn't help much in figuring out what the problem is here.
