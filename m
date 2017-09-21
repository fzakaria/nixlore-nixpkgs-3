From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2016.11.5 -> 2017.7.1
Date: Thu, 21 Sep 2017 08:16:03 +0000
Message-ID: <29626.c331085884@nixpkgs.nixlore.dev>
In-Reply-To: <29626@nixpkgs.nixlore.dev>
References: <29626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29626#issuecomment-331085884
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Salt unity seems not to work:
```console
$ salt-unity
Traceback (most recent call last):
  File "/nix/store/ldhz45kaba0mlab6fk8mml3nxn2j933h-salt-2017.7.1/bin/.salt-unity-wrapped", line 8, in <module>
    from salt.scripts import salt_unity
ImportError: cannot import name salt_unity
```
