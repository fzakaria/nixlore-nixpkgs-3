From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: 3.35 -> unstable
Date: Fri, 13 Apr 2018 11:45:28 +0000
Message-ID: <38738.c381110667@nixpkgs.nixlore.dev>
In-Reply-To: <38738@nixpkgs.nixlore.dev>
References: <38738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38738#issuecomment-381110667
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

// cc @dotlambda @FRidh

It seems that there is no version on pypi that wants prawcore == 0.15, this is praw 5.4.0:
```/tmp/nix-build-python3.6-praw-5.4.0.drv-0/source/dist /tmp/nix-build-python3.6-praw-5.4.0.drv-0/source
Processing ./praw-5.4.0-py2.py3-none-any.whl
Collecting prawcore<0.15,>=0.14.0 (from praw==5.4.0)
  Could not find a version that satisfies the requirement prawcore<0.15,>=0.14.0 (from praw==5.4.0) (from versions: )
No matching distribution found for prawcore<0.15,>=0.14.0 (from praw==5.4.0)
builder for ‘/nix/store/26v9gjg79njpvn8izffymrir40398wg0-python3.6-praw-5.4.0.drv’ failed with exit code 1
error: build of ‘/nix/store/26v9gjg79njpvn8izffymrir40398wg0-python3.6-praw-5.4.0.drv’ failed
```
