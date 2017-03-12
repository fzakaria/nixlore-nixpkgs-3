From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 17.03
Date: Sun, 12 Mar 2017 22:10:49 +0000
Message-ID: <23253.c285981083@nixpkgs.nixlore.dev>
In-Reply-To: <23253@nixpkgs.nixlore.dev>
References: <23253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23253#issuecomment-285981083
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aliceml returned this gem: 
```
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
````

There are many other issues; my recommendation would be to tell upstream to fix their system first and get it out of Nix. After it's fixed, it can be repackaged. The quality is just not there to have people look at this mess.
