From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake default install prefix is wrong
Date: Fri, 13 Apr 2018 15:48:15 +0000
Message-ID: <24215.c381178096@nixpkgs.nixlore.dev>
In-Reply-To: <24215@nixpkgs.nixlore.dev>
References: <24215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24215#issuecomment-381178096
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing the /var/empty thing comes from a combination of [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L10) and [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cmake/default.nix#L64).
