From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt4: add a toplevel entry for the version skype uses
Date: Tue, 26 Apr 2016 18:53:09 +0000
Message-ID: <14751.c214848357@nixpkgs.nixlore.dev>
In-Reply-To: <14751@nixpkgs.nixlore.dev>
References: <14751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14751#issuecomment-214848357
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not so keen on adding an expensive build just to make a proprietary package happy. Has anybody tried finding out what the cause of the problem is (e.g. getting a core dump from a debug symbol enabled build of Qt)? I did try a build of Qt with the new C++11 ABI disabled, since it was rumored that might be the cause, but it didn't fix the segfault...
