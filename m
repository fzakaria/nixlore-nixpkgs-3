From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-0.4.1 fails to build
Date: Tue, 16 Oct 2018 12:37:04 +0000
Message-ID: <48158.c430220526@nixpkgs.nixlore.dev>
In-Reply-To: <48158@nixpkgs.nixlore.dev>
References: <48158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48158#issuecomment-430220526
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that works. Is there anything I can do to fix the package for other users? I could disable the problematic tests (I think they were enabled in #46562), or is there some way of saying a package must be built without sandboxing? Or only to run certain tests if sandboxing is disabled?
