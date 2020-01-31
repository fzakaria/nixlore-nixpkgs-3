From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csound: 6.13.0 -> 6.14.0
Date: Fri, 31 Jan 2020 06:02:23 +0000
Message-ID: <78920.r351306637@nixpkgs.nixlore.dev>
In-Reply-To: <78920@nixpkgs.nixlore.dev>
References: <78920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78920#pullrequestreview-351306637
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

qt version could use some love

```
$ ./results/csound-qt/bin/csoundqt
[D][unknown:0 unknown]
[W][unknown:0 unknown] Could not find the Qt platform plugin "xcb" in ""
[F][unknown:0 unknown] This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
