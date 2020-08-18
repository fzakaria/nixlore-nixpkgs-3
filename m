From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anbox not working : session-manager, network connectivity
Date: Tue, 18 Aug 2020 11:05:31 +0000
Message-ID: <79258.c675413739@nixpkgs.nixlore.dev>
In-Reply-To: <79258@nixpkgs.nixlore.dev>
References: <79258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79258#issuecomment-675413739
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. It seems to work with networking as well:
```
anbox launch --package=org.anbox.appmgr --component=org.anbox.appmgr.AppViewActivit
```

```
 ✘ asbachb@nixos  ~  anbox wait-ready
[ 2020-08-18 11:02:43] [daemon.cpp:61@Run] Application manager service is not running yet
```
