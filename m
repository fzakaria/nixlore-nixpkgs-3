From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to install GOG games
Date: Fri, 01 Jun 2018 18:18:28 +0000
Message-ID: <41364.c393967320@nixpkgs.nixlore.dev>
In-Reply-To: <41364@nixpkgs.nixlore.dev>
References: <41364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41364#issuecomment-393967320
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chiiruno Can you link to their documentation for Linux where they specify what the system requirements are for a technical audience (I didn't find it immediately)?

If they do not offer that, you could ask them to provide this data on their website.

Failing all of the above, you want to do something like http://sandervanderburg.blogspot.com/2013/09/composing-fhs-compatible-chroot.html.

Generalizing all of that, I too would find it a nice feature if the following would be a shell session that actually worked out of the box on NixOS:

```
archlinux ls
nixos nixos --version
centos75 ls var
archlinux --shell
> Welcome to ArchLinux
$ ls 
```
With the right hardware it is even possible to make that work for Windows and Macs.
