From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Fri, 15 Jul 2016 14:06:53 +0000
Message-ID: <16752.c232959977@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232959977
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I take a closer look at it, my problem with font is a little different https://code.google.com/p/android/issues/detail?id=174496. I have not found anything close to a workaround. The "no text" problem described in https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232308332 was actually from the old/existing package, which I have given up on.

The latest update offers both android-studio-openjdk and android-studio-oraclejdk, with cleaned up dependencies and updated comments.

I don't think the old path (idea.android-studio) should be kept, as this has little to do with the old setup.

I tried to use the patch for the emulator, but run into [some driver issues](https://gist.github.com/phunehehe/3390ef17fae770f6028c7776a39fb641). As such I'm not comfortable putting it in under my name.

Update about the font issue: https://github.com/NixOS/nixpkgs/pull/21462.
