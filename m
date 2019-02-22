From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot cross-build Haskell-OpenGL for Android
Date: Fri, 22 Feb 2019 08:47:43 +0000
Message-ID: <56121.c466320978@nixpkgs.nixlore.dev>
In-Reply-To: <56121@nixpkgs.nixlore.dev>
References: <56121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56121#issuecomment-466320978
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably don’t want to build mesa on android. They aren’t going to work as well as the native driver. I think the ndk has its own opengl you can link agaibst?
