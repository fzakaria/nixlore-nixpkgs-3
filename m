From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix RPATH
Date: Tue, 30 May 2017 07:22:45 +0000
Message-ID: <26201.c304795883@nixpkgs.nixlore.dev>
In-Reply-To: <26201@nixpkgs.nixlore.dev>
References: <26201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26201#issuecomment-304795883
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right, I didn't realize there would (still) be the other patchelf running *afterwards*.

So the only remaining risk I can see is if calibre linked to library from some other path, though that doesn't seem too likely.  Well, *both* PRs seem OK to me :-)
