From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Mon, 31 Aug 2015 19:12:51 +0000
Message-ID: <9250.c136471642@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-136471642
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also

```
[anders@gurney:~]
$ wget -q https://raw.githubusercontent.com/ts468/nixpkgs/upstream.nixuser/nixup/modules/nixup/switch-to-configuration.pl
[anders@gurney:~]
$ md5sum switch-to-configuration.pl 
5554ec89848531c8bcb1cc66b4a9607d  switch-to-configuration.pl
[anders@gurney:~]
$ md5sum /etc/nixos/nixpkgs/nixos/modules/system/activation/switch-to-configuration.pl 
5554ec89848531c8bcb1cc66b4a9607d  /etc/nixos/nixpkgs/nixos/modules/system/activation/switch-to-configuration.pl
```

there is certainly some low-hanging fruit with regards to code reuse
