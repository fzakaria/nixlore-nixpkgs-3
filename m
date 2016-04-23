From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to boot after upgrade and *none* of the 15 other versions work either
Date: Sat, 23 Apr 2016 11:44:28 +0000
Message-ID: <14789.c213725917@nixpkgs.nixlore.dev>
In-Reply-To: <14789@nixpkgs.nixlore.dev>
References: <14789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14789#issuecomment-213725917
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness this is what Grub2 tries to do: 

![image](https://cloud.githubusercontent.com/assets/16732294/14761190/11706aa6-0959-11e6-8444-1fcd54e41eb8.png)

The repetition of `//` and `@//` seems suspicious indeed. Can we have an assertion somewhere that any configuration which has two subsequent `/` characters is _not_ considered to be a valid configuration?
