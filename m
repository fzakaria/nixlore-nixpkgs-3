From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.tensorflow build is broken on master
Date: Sun, 27 Oct 2019 15:49:45 +0000
Message-ID: <71578.c546707098@nixpkgs.nixlore.dev>
In-Reply-To: <71578@nixpkgs.nixlore.dev>
References: <71578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71578#issuecomment-546707098
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes but we'd have to at least duplicate `buildBazelPackage` as well to  make it use `bazel_0_x`. Or maybe make it possible to override the bazel that is used. That might come in handy in the future too, if they keep breaking backwards compatibility (although hopefully they don't now that we have 1.0).
