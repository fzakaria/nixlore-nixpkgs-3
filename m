From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP extend gitolite module to allow declarative configuration.
Date: Sat, 11 Jul 2015 09:18:42 +0000
Message-ID: <7949.c120597833@nixpkgs.nixlore.dev>
In-Reply-To: <7949@nixpkgs.nixlore.dev>
References: <7949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7949#issuecomment-120597833
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to.

I'm a bit unsure: I normally have my gitolite-admin key which is aliased to `@m` in my configuration, so I can add

```
repo foo
    @m = RW+
```

How to replicate this?
