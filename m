From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt 5.12.0 -> 5.12.3 WIP
Date: Sat, 27 Apr 2019 20:06:24 +0000
Message-ID: <60119.c487315806@nixpkgs.nixlore.dev>
In-Reply-To: <60119@nixpkgs.nixlore.dev>
References: <60119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60119#issuecomment-487315806
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes there was.

[config.log](https://github.com/NixOS/nixpkgs/files/3124296/config.log)

The first `FAILED` is about not finding `zlib`:
```
None of [libz.so libz.a] found in [] and global paths.
```
