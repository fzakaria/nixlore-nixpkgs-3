From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: 3.8.0 -> 3.9.0
Date: Wed, 31 Aug 2016 05:36:42 +0000
Message-ID: <18007.c243663340@nixpkgs.nixlore.dev>
In-Reply-To: <18007@nixpkgs.nixlore.dev>
References: <18007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18007#issuecomment-243663340
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, rebased against master and applied @fpletz's fix.  Everything builds again!  Now LLVM only needs to get the release out of the door.

@copumpkin Good point about the commit message.  I think we already had `llvm: 3.7.0 -> 3.8.0`, so I tried to be consistent.  Have you tried building it on Darwin?
