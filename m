From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locate: `/var/cache/locatedb': No such file or directory
Date: Fri, 12 Jan 2018 13:43:58 +0000
Message-ID: <17397.c357241709@nixpkgs.nixlore.dev>
In-Reply-To: <17397@nixpkgs.nixlore.dev>
References: <17397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17397#issuecomment-357241709
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst this is just to report that with 

```
nixos-version
17.09.2683.360089b3521 (Hummingbird)
```

the issue does not present itself any longer: `/var/cache/locatedb` is created the first time that `update-locatedb.service` is run.

It may be time to close this issue and #14132 too?
