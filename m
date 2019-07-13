From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 72: ffmpeg-4.1.3: 2 advisories
Date: Sat, 13 Jul 2019 13:01:36 +0000
Message-ID: <64656.c511120480@nixpkgs.nixlore.dev>
In-Reply-To: <64656@nixpkgs.nixlore.dev>
References: <64656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64656#issuecomment-511120480
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.1.4 would fail to build for us (both -full and normal):
```
qdm2_tablegen.c:(.text+0x403): undefined reference to `avpriv_request_sample'
```
