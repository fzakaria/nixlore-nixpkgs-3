From: "eoli3n" <eoli3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anbox not working : session-manager, network connectivity
Date: Fri, 07 Feb 2020 10:06:35 +0000
Message-ID: <79258.c583321226@nixpkgs.nixlore.dev>
In-Reply-To: <79258@nixpkgs.nixlore.dev>
References: <79258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79258#issuecomment-583321226
X-GitHub-Login: eoli3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just retried and running "launch" opens application manager 
```
$ anbox launch --package=org.anbox.appmgr --component=org.anbox.appmgr.AppViewActivity
```
Session-manager gives me a weird warning
```
$ anbox session-manager
[ 2020-02-07 10:05:26] [daemon.cpp:61@Run] bind: Address already in use
```
