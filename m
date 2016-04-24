From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-stable has an invalid sha256 hash
Date: Sun, 24 Apr 2016 22:58:39 +0000
Message-ID: <14961.c214058575@nixpkgs.nixlore.dev>
In-Reply-To: <14961@nixpkgs.nixlore.dev>
References: <14961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14961#issuecomment-214058575
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is amiss, the download is way smaller than it ought to be. Upstream .deb is ~50MB

The archive served by the mirror appears to be corrupted:

> dpkg-deb (subprocess): cannot copy archive member from 'google-chrome-stable_49.0.2623.87-1_amd64.deb' to decompressor pipe: unexpected end of file or stream
> dpkg-deb (subprocess): decompressing archive member: lzma error: unexpected end of input
> tar: Unexpected EOF in archive
> tar: Error is not recoverable: exiting now
> dpkg-deb: error: subprocess tar returned error exit status 2
