From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draftsight: 2018SP2 -> 2019SP0
Date: Mon, 08 Apr 2019 21:42:05 +0000
Message-ID: <58666.r224101949@nixpkgs.nixlore.dev>
In-Reply-To: <58666@nixpkgs.nixlore.dev>
References: <58666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58666#pullrequestreview-224101949
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds but looks broken indeed: 

```
$ DraftSight
/nix/store/9dfz2x9crnl9b2slk05lrcn16yznkfh6-draftsight-2019SP0/draftsight/opt/dassault-systemes/DraftSight/Linux/DraftSight: error while loading shared libraries: libharfbuzz.so.0: cannot open shared object file: No such file or directory
```
