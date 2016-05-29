From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pitivi runtime error on master
Date: Sun, 29 May 2016 20:20:00 +0000
Message-ID: <15812.c222380545@nixpkgs.nixlore.dev>
In-Reply-To: <15812@nixpkgs.nixlore.dev>
References: <15812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15812#issuecomment-222380545
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating to latest dev version (0.95-430), but it has grown a new (hard) dependency:

```
$ PYTHONPATH= ./result/bin/pitivi 
ERROR - The following hard dependencies are unmet:
==================================================
- GstTranscoder not found on the system
...
```
