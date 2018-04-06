From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling for mingw doesn't find gcc DLLs
Date: Fri, 06 Apr 2018 18:40:02 +0000
Message-ID: <38451.c379341004@nixpkgs.nixlore.dev>
In-Reply-To: <38451@nixpkgs.nixlore.dev>
References: <38451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38451#issuecomment-379341004
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I talked a bit on #msys and making the script traverse more directories seems like the right approach. Libraries still be "installed" in `lib/`, but be put in `bin/` for each use.
