From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 0.12.25 -> 0.13.4
Date: Fri, 27 May 2016 20:26:10 +0000
Message-ID: <15730.c222245197@nixpkgs.nixlore.dev>
In-Reply-To: <15730@nixpkgs.nixlore.dev>
References: <15730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15730#issuecomment-222245197
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-pick this into 16.03 and now run it on my system. Works great. Many thanks!

My one concern is that the only binary installed by the new 0.13.4 package seems to be `synclient` while the old 0.12 synclient package installed several binaries:

```
rycee@beta:~$ ls /nix/store/fdamfamfnr1bqpl723jn8d2k6rjbnb06-go1.5-syncthing-v0.12.19-bin/bin
stcompdirs  stfileinfo    stindex    stwatchfile
stevents    stfinddevice  stsigtool  syncthing
```

I've never knowingly used these other binaries but perhaps they are expected by somebody?
