From: "alekcz" <alekcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixie: 1356 -> 1367
Date: Mon, 22 Jan 2018 07:25:34 +0000
Message-ID: <34118.c359344132@nixpkgs.nixlore.dev>
In-Reply-To: <34118@nixpkgs.nixlore.dev>
References: <34118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34118#issuecomment-359344132
X-GitHub-Login: alekcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas the last merge broke the build. We need one of the maintainers to roll back to merge #531. The other problem is our build script on Travis doesn't pick up runtime errors. That's how the broken merge happened. I'm working to fix our build script.  

See https://github.com/pixie-lang/pixie/issues/535
