From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot cross-build Haskell-OpenGL for Android
Date: Fri, 22 Feb 2019 23:13:20 +0000
Message-ID: <56121.c466581244@nixpkgs.nixlore.dev>
In-Reply-To: <56121@nixpkgs.nixlore.dev>
References: <56121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56121#issuecomment-466581244
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not 100% sure but i suspect that haskell opengl does not work with the embedded versions of OpenGL provided by android. You might be able to use this one though:

http://hackage.haskell.org/package/opengles
