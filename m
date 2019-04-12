From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update (ldc: 1.14.0 -> 1.15.0, dmd: 2.084.1 -> 2.085.1, dtools: 2.084.1 -> 2.085.1, dub: 1.13.0 -> 1.14.0)
Date: Fri, 12 Apr 2019 04:14:32 +0000
Message-ID: <59197.c482430747@nixpkgs.nixlore.dev>
In-Reply-To: <59197@nixpkgs.nixlore.dev>
References: <59197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59197#issuecomment-482430747
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got another problem on macOS because of one test binary using a relative rpath to reference the dylib but it was solvable by setting the _DYLD_LIBRARY_PATH_ environment variable.
So everything should be green now.
