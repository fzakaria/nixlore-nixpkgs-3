From: "2chilled" <2chilled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload: init at stable
Date: Fri, 28 Oct 2016 05:12:29 +0000
Message-ID: <19833.c256837891@nixpkgs.nixlore.dev>
In-Reply-To: <19833@nixpkgs.nixlore.dev>
References: <19833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19833#issuecomment-256837891
X-GitHub-Login: 2chilled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh This looks promising. Although there's a missing piece as I get
```
Traceback (most recent call last):
  File "/nix/store/g3piccnmjlfzqcphbnkzpr9yclgz7i2j-pyLoad-0.4.9/bin/.pyLoadCore-wrapped", line 8, in <module>
    from pyLoadCore import main
ImportError: No module named pyLoadCore
```
when running the bin/pyLoadCore. I'll take a look at that when I've more time.
