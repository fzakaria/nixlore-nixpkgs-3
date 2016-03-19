From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Tortoisehg 3.7.1 and icon_path fix
Date: Sat, 19 Mar 2016 19:36:15 +0000
Message-ID: <13523.c198775005@nixpkgs.nixlore.dev>
In-Reply-To: <13523@nixpkgs.nixlore.dev>
References: <13523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13523#issuecomment-198775005
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm struggling to find motivation. Learning about nix has been interesting, and I would like to contribute a proper fix, but what I have works for me and I'm hitting obstacles at every turn. For example:

```
~/src/nixpkgs$ git pull tortoisehg-3.7.1
fatal: 'tortoisehg-3.7.1' does not appear to be a git repository
```

We're doing a migration from hg to git at work and it's really got me down.

Another demotivator is that hg was updated to 3.7.1 without checking this package that depends on it. (d4193c82c13e190b516ccaa9930544d4cdeaa98c)

@danbst, are you perhaps willing to clean up this PR?
