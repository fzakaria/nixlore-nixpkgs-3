From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding `xcodebuild` to stdenv on Darwin?
Date: Thu, 09 Jan 2014 07:30:33 +0000
Message-ID: <1183.c31908257@nixpkgs.nixlore.dev>
In-Reply-To: <1183@nixpkgs.nixlore.dev>
References: <1183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1183#issuecomment-31908257
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding xcodebuild is not worse than the darwin build system we already have. It already depends on the native-cctools which may create platform-specific build. On Apple machines, it is quite hard to keep old system any way since Apple intentionally makes obsolete system not usable for development, (In my case, I could not find Xcode which is compatible with my current mac OS any more without upgrading the OS itself.)  So we had better keep targeting a few newest system by keeping hydra buildbot up-to-date.
