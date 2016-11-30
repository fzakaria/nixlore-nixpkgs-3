From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clisp-2.49 doesn't work with PaX on nixos-unstable
Date: Wed, 30 Nov 2016 00:24:02 +0000
Message-ID: <17713.c263744468@nixpkgs.nixlore.dev>
In-Reply-To: <17713@nixpkgs.nixlore.dev>
References: <17713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17713#issuecomment-263744468
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this is actually due to a problem with the way clisp is packaged. I've played with a minimal clisp build that works fine under PaX. (EDIT: libffcall vs libffi was probably a red herring).
