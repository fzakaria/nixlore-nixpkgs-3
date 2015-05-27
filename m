From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with lightdm
Date: Wed, 27 May 2015 10:55:55 +0000
Message-ID: <7902.c105867740@nixpkgs.nixlore.dev>
In-Reply-To: <7902@nixpkgs.nixlore.dev>
References: <7902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7902#issuecomment-105867740
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington: I wonder if the capability support in libgcrypt is a good default setting. So far I only know about it causing trouble. I checked some distros, and none have libgcrypt depending on libcap (Debian, Fedora, Arch, Ubuntu). It might be just that such config receives too little testing.
