From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid kernel sources reference in a kernel module closure
Date: Thu, 18 Jan 2018 14:44:11 +0000
Message-ID: <34006.c358667211@nixpkgs.nixlore.dev>
In-Reply-To: <34006@nixpkgs.nixlore.dev>
References: <34006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34006#issuecomment-358667211
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The string is the path to a header in the kernel sources.
In a  `.o` file that is used to link the module, there is the string:
```
/nix/store/8isavlq67qrhd9xqb672h4p4waymyj24-linux-4.9.49-dev/lib/modules/4.9.49/source/include/linux/uaccess.h
```
To be honnest, it's really not easy to debug such kind of stuffs...
