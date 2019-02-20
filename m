From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: choose correct executable when restarting
Date: Wed, 20 Feb 2019 12:13:25 +0000
Message-ID: <55739.c465549487@nixpkgs.nixlore.dev>
In-Reply-To: <55739@nixpkgs.nixlore.dev>
References: <55739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55739#issuecomment-465549487
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@igsha I think that `sys.argv[0]` would still be `..qutebrowser-wrapped-wrapped` and the env vars set by `.qutebrowser-wrapped` would be lost. Feel free to try it out and report back.
