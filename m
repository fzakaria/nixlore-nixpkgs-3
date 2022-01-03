From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Tracker: no miners
Date: Mon, 03 Jan 2022 21:12:40 +0000
Message-ID: <53110.c1004362184@nixpkgs.nixlore.dev>
In-Reply-To: <53110@nixpkgs.nixlore.dev>
References: <53110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53110#issuecomment-1004362184
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me now:

```ShellSession
$ result/libexec/tracker3/daemon --list-miners-available
Found 1 miner installed:
  org.freedesktop.Tracker3.Miner.Files
```

The command is not available by default, tracked by #153378.
