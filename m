From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Instructions for generating hashed passwords for mosquitto are incorrect
Date: Fri, 23 Oct 2020 12:43:23 +0000
Message-ID: <27996.c715317893@nixpkgs.nixlore.dev>
In-Reply-To: <27996@nixpkgs.nixlore.dev>
References: <27996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27996#issuecomment-715317893
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this?

```
$ echo test | mosquitto_passwd -c -b passwd test /dev/stdin
```
