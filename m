From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Wed, 05 Dec 2018 11:27:24 +0000
Message-ID: <51551.c444453169@nixpkgs.nixlore.dev>
In-Reply-To: <51551@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#issuecomment-444453169
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs a changelog since our acme certificates are not readable by default
by the nginx user.

```
$ sudo ls -la /var/lib/acme/thalheim.io/
total 31
drwx------  2 root root    6 Sep 29 22:18 .
```
