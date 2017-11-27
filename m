From: "tomster" <tomster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chefdk: 1.3.40 -> 2.3.4
Date: Mon, 27 Nov 2017 14:01:28 +0000
Message-ID: <32107.c347189743@nixpkgs.nixlore.dev>
In-Reply-To: <32107@nixpkgs.nixlore.dev>
References: <32107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32107#issuecomment-347189743
X-GitHub-Login: tomster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR when running actual sessions with this version my output is littered with the following errors/warnings:

```
       Ignoring ffi-1.9.18 because its extensions are not built.  Try: gem pristine ffi --version 1.9.18
       Ignoring unf_ext-0.0.7.4 because its extensions are not built.  Try: gem pristine unf_ext --version 0.0.7.4
       Ignoring wdm-0.1.1 because its extensions are not built.  Try: gem pristine wdm --version 0.1.1
```
- perhaps some dependencies need to be updated?
