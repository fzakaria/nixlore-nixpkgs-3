From: "necramirez" <necramirez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tig: fails to run on Darwin
Date: Thu, 30 Jul 2015 10:29:47 +0000
Message-ID: <8660.c126267727@nixpkgs.nixlore.dev>
In-Reply-To: <8660@nixpkgs.nixlore.dev>
References: <8660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8660#issuecomment-126267727
X-GitHub-Login: necramirez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I followed the instructions here:  https://github.com/jonas/tig/blob/master/INSTALL.adoc

```
$ git clone https://github.com/jonas/tig.git
$ make configure
$ ./configure --prefix=$HOME/local
$ make
$ make install
```
