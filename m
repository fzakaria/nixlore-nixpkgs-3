From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake/bro: Unable to find python (FindPythonInterp)
Date: Fri, 18 Nov 2016 13:16:36 +0000
Message-ID: <20522.c261529189@nixpkgs.nixlore.dev>
In-Reply-To: <20522@nixpkgs.nixlore.dev>
References: <20522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20522#issuecomment-261529189
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok long story short it was a bro build script bug which should have failed in previous versions of bro but it only started failing now for some reason. it was basically grepping 'ls -r /usr/bin' for python. it only found python by chance.
