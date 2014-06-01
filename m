From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build ppl and gmp correctly for building gcc48 on darwin
Date: Sun, 01 Jun 2014 18:48:19 +0000
Message-ID: <2522.c44785470@nixpkgs.nixlore.dev>
In-Reply-To: <2522@nixpkgs.nixlore.dev>
References: <2522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2522#issuecomment-44785470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could only find reference to of `-fexceptions` usage when people were trying to make something build (ppl probably), but we do not have such problems on linux, and other distros (Arch, Debian) also don't pass the flag. I guess the `--enable-cxx` flag that all use might fix such problems automatically.

Updated only to affect darwin: 6bc20ea.
