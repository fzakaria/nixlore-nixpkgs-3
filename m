From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwsafe stopped working
Date: Fri, 13 Apr 2018 14:46:42 +0000
Message-ID: <38727.c381158852@nixpkgs.nixlore.dev>
In-Reply-To: <38727@nixpkgs.nixlore.dev>
References: <38727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38727#issuecomment-381158852
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, let's see:

```
[mark@nixos:~]$ echo $LANG
en_US.utf8

[mark@nixos:~]$ echo $LC_ALL

```

> Could also be an upstream bug in the application that only occurs with your specific local database and configuration files...

It used to work with this exact database and I tried to wipe config (even though it's the default config `pwsafe` populated itself).
