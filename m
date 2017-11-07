From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc-2.26-75
Date: Tue, 07 Nov 2017 05:55:17 +0000
Message-ID: <28622.c342383358@nixpkgs.nixlore.dev>
In-Reply-To: <28622@nixpkgs.nixlore.dev>
References: <28622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28622#issuecomment-342383358
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this will cause relatively lots of build-time breakages.  I will try to patch some, mainly older versions of gcc and llvm, and anything blocking "important" packages, but I can't manage everything.
