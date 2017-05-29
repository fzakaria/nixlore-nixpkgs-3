From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: Don't change the rpath to point to gcc4.9
Date: Mon, 29 May 2017 19:45:58 +0000
Message-ID: <26213.c304721296@nixpkgs.nixlore.dev>
In-Reply-To: <26213@nixpkgs.nixlore.dev>
References: <26213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26213#issuecomment-304721296
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I think I recall. Tensorflow requires the compiler during runtime. 
Some time after @teh proposed adding extra paths to `python.buildEnv`. I think that was related. 

What should be done, is hardcoding the paths to the compiler.

See also https://github.com/NixOS/nixpkgs/pull/18273#issuecomment-288489175
