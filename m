From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Mon, 03 Aug 2020 13:14:13 +0000
Message-ID: <29661.c668015844@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-668015844
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stephane-rolland It would help for people to understand the issue if you provided your build logs and/or expressions. CMake doesn't hide the error messages, but you might appear in the middle of the log if you build with many cores (`enableParallelBuilding = true;`). If you want a more verbose output, you could set `VERBOSE=1;`.
