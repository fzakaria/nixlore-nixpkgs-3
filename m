From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pythonPackages.pyglet: 1.1.2 -> 1.2.4
Date: Tue, 05 Jan 2016 09:25:22 +0000
Message-ID: <12122.c168944422@nixpkgs.nixlore.dev>
In-Reply-To: <12122@nixpkgs.nixlore.dev>
References: <12122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12122#issuecomment-168944422
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can discard the result of the Travis build. It failed because it took too long to build. Apparently it had to build PyPy which takes a long time.

I can recommend testing with `nox-review pr 12122` to test also all dependents. It seems that in this case only a single package depends on `pyglet`, `'printrun`.
