From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for macos
Date: Tue, 11 Apr 2017 06:43:31 +0000
Message-ID: <24700.c293166287@nixpkgs.nixlore.dev>
In-Reply-To: <24700@nixpkgs.nixlore.dev>
References: <24700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24700#issuecomment-293166287
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved the package names to the start of the commit messages.  Split the request into three commits (one for each package).  I also moved the `gtk` from `buildInputs` to `propergatedBuildInputs` in the `gtk-mac-integration` package.
