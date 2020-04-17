From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add peertube
Date: Fri, 17 Apr 2020 06:42:54 +0000
Message-ID: <84189.c615072916@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189#issuecomment-615072916
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm. Any idea why the peertube instance would randomly try to write to the store?

```
2020-04-15 23:35:23.766 info: Removing bad actor follows (scheduler).
2020-04-15 23:35:26.481 error: uncaughtException: EROFS: read-only file system, open '/nix/store/xxxxxxxxxxxxxxxxxx-peertube-v2.1.1/node_modules/youtube-dl/bin/youtube-dl'
```
