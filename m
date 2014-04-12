From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] new package : cinnamon-settings-daemon
Date: Sat, 12 Apr 2014 08:25:45 +0000
Message-ID: <2205.c40275035@nixpkgs.nixlore.dev>
In-Reply-To: <2205@nixpkgs.nixlore.dev>
References: <2205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2205#issuecomment-40275035
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running the daemon `libexec/cinnamon-settings-daemon`, but it seems it needs some wrapping:

```
Settings schema 'org.cinnamon.settings-daemon.plugins' is not installed
```
