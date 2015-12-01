From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa_drivers: build with older LLVM 3.6
Date: Tue, 01 Dec 2015 13:58:08 +0000
Message-ID: <11367.c160976996@nixpkgs.nixlore.dev>
In-Reply-To: <11367@nixpkgs.nixlore.dev>
References: <11367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11367#issuecomment-160976996
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like LLVM 3.7 is required to support OpenGL 4.1 in newer devices. In that light, I'm not going to push for including this in Nixpkgs unless more people come forward with problems.
