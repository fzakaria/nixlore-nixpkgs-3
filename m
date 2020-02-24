From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No input devices available
Date: Mon, 24 Feb 2020 15:26:10 +0000
Message-ID: <80960.c590379538@nixpkgs.nixlore.dev>
In-Reply-To: <80960@nixpkgs.nixlore.dev>
References: <80960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80960#issuecomment-590379538
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems OK on my laptop with `20.03beta248`; I'm not aware of any special config either.  Maybe mine is too old:
```
$ lspci | grep Audio
Audio device: Intel Corporation 6 Series/C200 Series Chipset Family High Definition Audio Controller (rev 04)
```
