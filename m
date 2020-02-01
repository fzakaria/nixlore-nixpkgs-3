From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcowsay: Init at 1.5
Date: Sat, 01 Feb 2020 22:36:01 +0000
Message-ID: <79024.c581076384@nixpkgs.nixlore.dev>
In-Reply-To: <79024@nixpkgs.nixlore.dev>
References: <79024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79024#issuecomment-581076384
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ result/bin/xcowsay "hullo"
...works fine
$ result/bin/xcowfortune 
env: ‘fortune’: No such file or directory
$ result/bin/xcowdream 
result/bin/xcowdream: line 2: exec: xcowsay: not found
$ result/bin/xcowthink 
result/bin/xcowthink: line 2: exec: xcowsay: not found
```
