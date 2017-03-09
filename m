From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Link against lua correctly
Date: Thu, 09 Mar 2017 23:44:26 +0000
Message-ID: <6311.c285521028@nixpkgs.nixlore.dev>
In-Reply-To: <6311@nixpkgs.nixlore.dev>
References: <6311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6311#issuecomment-285521028
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Ugh, it seems so:~~
```
-r-xr-xr-x 1 root root 190576 Jan  1  1970 liblua.5.2.3.dylib
lrwxrwxrwx 1 root root     13 Jan  1  1970 liblua.dylib -> liblua..dylib
lrwxrwxrwx 1 root root     18 Jan  1  1970 liblua..dylib -> liblua.5.2.3.dylib
dr-xr-xr-x 1 root root     12 Jan  1  1970 pkgconfig
```
