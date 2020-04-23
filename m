From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowbar: init at unstable-2020-04-23
Date: Thu, 23 Apr 2020 20:57:14 +0000
Message-ID: <85797.c618665896@nixpkgs.nixlore.dev>
In-Reply-To: <85797@nixpkgs.nixlore.dev>
References: <85797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85797#issuecomment-618665896
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I am not too sure about what you meant by your comment...

As the PR to upstream has been merged, I updated the one here to `unstable-2020-04-23` referencing the latest commit.
However, the "sanity check" triggers a
```
Traceback (most recent call last):
  File "/nix/store/s2jzaarx2gwbiqgpcxbl7znibafjfrag-crowbar-unstable-2020-04-23/bin/.crowbar-wrapped", line 6, in <module>
    from crowbar import main
ModuleNotFoundError: No module named 'crowbar'
```
That I can't reproduce. Did I package `crowbar` wrong?
