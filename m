From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jfbview: 0.5.4 -> 0.5.5
Date: Sun, 25 Mar 2018 21:17:03 +0000
Message-ID: <37654.c376004254@nixpkgs.nixlore.dev>
In-Reply-To: <37654@nixpkgs.nixlore.dev>
References: <37654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37654#issuecomment-376004254
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove these lines before merging, package is no longer broken:

```
# incompatible with latest mupdf, see https://github.com/jichu4n/JFBView/issues/17
broken = true;
```
