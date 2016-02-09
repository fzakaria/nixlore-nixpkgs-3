From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.23.0 -> 0.26.0
Date: Tue, 09 Feb 2016 23:32:24 +0000
Message-ID: <12572.c182133330@nixpkgs.nixlore.dev>
In-Reply-To: <12572@nixpkgs.nixlore.dev>
References: <12572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12572#issuecomment-182133330
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After that PR I am seeing the same python path issue.
``` py
% ./result/bin/mesos cat
Traceback (most recent call last):
  File "/nix/store/vw4g9ysfj2xzkjddidliginqw3wsk775-mesos-0.26.0/bin/.mesos-cat-wrapped", line 12, in <module>
    from mesos import http
ImportError: No module named mesos
```
