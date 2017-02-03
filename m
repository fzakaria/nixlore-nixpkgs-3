From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi regression: wifi dies after some uptime
Date: Fri, 03 Feb 2017 11:34:06 +0000
Message-ID: <22365.c277226913@nixpkgs.nixlore.dev>
In-Reply-To: <22365@nixpkgs.nixlore.dev>
References: <22365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22365#issuecomment-277226913
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this problem with the same wifi chip and the same kernel version on unstable on a T440s.

```
$ lspci
# ...
03:00.0 Network controller: Intel Corporation Wireless 7260 (rev 83)
$ uname -a
Linux turingmachine 4.4.45 #1-NixOS SMP Thu Jan 26 07:24:03 UTC 2017 x86_64 GNU/Linux
```
