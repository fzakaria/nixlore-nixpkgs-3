From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: ensure CMAKE_SYSTEM_NAME=Windows on mingw cross builds
Date: Tue, 18 Sep 2018 08:12:05 +0000
Message-ID: <46773.c422298318@nixpkgs.nixlore.dev>
In-Reply-To: <46773@nixpkgs.nixlore.dev>
References: <46773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46773#issuecomment-422298318
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks for the review @matthewbauer @Ericson2314 - I agree it would be ideal if this were to be fixed for all packages at once via the cmake setup hook. I would be happy to try to contribute a patch to that effect. However, I'm not that experienced with setup hooks, so please forgive me for I cannot see immediately how to easily detect within a setup hook that we are running a mingw build (or more generally, that we are running a cross build and what the target then is). I've grep'd all current setup hooks in the repository for inspiration, to no avail. Suggestions?
