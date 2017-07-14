From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting /nix/store and updating grub results into unbootable system
Date: Fri, 14 Jul 2017 08:22:32 +0000
Message-ID: <14999.c315301737@nixpkgs.nixlore.dev>
In-Reply-To: <14999@nixpkgs.nixlore.dev>
References: <14999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14999#issuecomment-315301737
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# Figure out what filesystem is used for the directory with init/initrd/kernel files
```
Can anyone please rewrite the purpose of that function in a way that is unambiguous? 

I am fairly sure I could replace some 70 lines of code with 5 or so that would be more robust, if that's done.
