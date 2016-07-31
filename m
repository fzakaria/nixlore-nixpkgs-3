From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Sun, 31 Jul 2016 12:42:30 +0000
Message-ID: <16752.c236427935@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-236427935
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to use the patch for the emulator, but run into some driver issues. As such I'm not comfortable putting it in under my name.

The driver issues you mention (https://gist.github.com/phunehehe/3390ef17fae770f6028c7776a39fb641) might be due to https://github.com/NixOS/nixpkgs/issues/9415 ("libGL not working on non-NixOS (without setting up)").

I'll probably add that emulator patch at some point myself, no worries.
