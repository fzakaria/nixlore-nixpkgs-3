From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.23.0 -> 0.26.0
Date: Sat, 06 Feb 2016 00:23:06 +0000
Message-ID: <12572.c180633015@nixpkgs.nixlore.dev>
In-Reply-To: <12572@nixpkgs.nixlore.dev>
References: <12572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12572#issuecomment-180633015
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry wasn't log but cat and ps:
```
robin@graffel [12:22:03] [~/dev/nixpkgs] [kevincox-mesos-upgrade *]
-> % ./result/bin/mesos cat
Traceback (most recent call last):
  File "/nix/store/ar6l663f2clvqzh11jvi377jykqf2izx-mesos-0.26.0/bin/.mesos-cat-wrapped", line 12, in <module>
    from mesos import http
ImportError: No module named mesos
robin@graffel [12:22:05] [~/dev/nixpkgs] [kevincox-mesos-upgrade *]
-> % ./result/bin/mesos ps
Traceback (most recent call last):
  File "/nix/store/ar6l663f2clvqzh11jvi377jykqf2izx-mesos-0.26.0/bin/.mesos-ps-wrapped", line 10, in <module>
    from mesos import http
ImportError: No module named mesos

```
