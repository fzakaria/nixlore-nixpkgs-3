From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lz4: 131 -> 1.8.2
Date: Sat, 09 Jun 2018 06:53:57 +0000
Message-ID: <41293.c395945923@nixpkgs.nixlore.dev>
In-Reply-To: <41293@nixpkgs.nixlore.dev>
References: <41293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41293#issuecomment-395945923
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, spice configure fails with:
```
configure:13873: $PKG_CONFIG --exists --print-errors "liblz4 >= 129"
Requested 'liblz4 >= 129' but version of lz4 is 1.8.2
You may find new versions of lz4 at http://www.lz4.org/
```
This is fixed in spice 0.14.0, I'm going to update it.
