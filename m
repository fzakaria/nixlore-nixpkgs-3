From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depricate mozart-1.4 for mozart-2
Date: Sun, 09 Nov 2014 15:53:37 +0000
Message-ID: <4478.c62307819@nixpkgs.nixlore.dev>
In-Reply-To: <4478@nixpkgs.nixlore.dev>
References: <4478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4478#issuecomment-62307819
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, I'm working on the src build, secondly there are many binary distributions in nixpkgs, so in all honesty its makes no difference, other than the script is really easy to write.

The src build requires:
- sed'ing cmake scripts to add clang and gtest stuff
- change cmake script to point to nixos deps
