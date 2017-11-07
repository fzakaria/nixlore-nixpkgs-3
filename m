From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_fwupd:_0.9.6_=E2=86=92_1.0.1?=
Date: Tue, 07 Nov 2017 15:58:36 +0000
Message-ID: <30252.c342528909@nixpkgs.nixlore.dev>
In-Reply-To: <30252@nixpkgs.nixlore.dev>
References: <30252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30252#issuecomment-342528909
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure, but couldn't these messages just mean that some hardware or vendor-specific plugins can't be loaded because they don't correspond to the actual hardware?  The only oddity is the first line, which may just mean that fwupdmgr is trying to load a database from a wrong location. 

On a related topic, I'd like to test this PR, but I don't know how.  Do I need to fork nixpkgs, merge  jtojnar's branch and somehow instruct NixOS  to get nixpkgs from my fork?  I'd appreciate pointers to relevant documentations, I don't know what to search for.  Thanks!
