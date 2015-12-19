From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.slurm-llnl-full: Add full variant of slurm-llnl
Date: Sat, 19 Dec 2015 13:47:50 +0000
Message-ID: <11820.c165985428@nixpkgs.nixlore.dev>
In-Reply-To: <11820@nixpkgs.nixlore.dev>
References: <11820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11820#issuecomment-165985428
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failed because:

```
The log length has exceeded the limit of 4 MB (this usually means that the test suite is raising the same exception over and over).

The job has been terminated
```

while re-buiding GTK. This is not a build failure.
