From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 0.10.6 -> 0.11
Date: Sun, 12 Jan 2020 04:52:24 +0000
Message-ID: <77483.c573382062@nixpkgs.nixlore.dev>
In-Reply-To: <77483@nixpkgs.nixlore.dev>
References: <77483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77483#issuecomment-573382062
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the version could have been patched in, if you still feel like trying to update the package, please re-open :)

example
```
  sed -i '/#define VERSION/c\#define VERSION ${version}' config.h
```
