From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS in Windows Store for Windows Subsystem for Linux (WSL)
Date: Thu, 26 Oct 2017 21:15:14 +0000
Message-ID: <30391.c339803194@nixpkgs.nixlore.dev>
In-Reply-To: <30391@nixpkgs.nixlore.dev>
References: <30391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30391#issuecomment-339803194
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record I have hit https://github.com/Microsoft/WSL/issues/1671. Not only WSL seems to be unbearably slow, it would also fail strangely with this error:
```
error: setting synchronous mode: disk I/O error
```
My feeling is that WSL is too beta and adding an official NixOS image to the Windows Store might be premature.
