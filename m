From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Fri, 15 Nov 2019 23:40:45 +0000
Message-ID: <60182.c554571577@nixpkgs.nixlore.dev>
In-Reply-To: <60182@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#issuecomment-554571577
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tex We have always lacked a sufficiently good automated mechanism for copying all of the required DLLs into the `bin/` directory. But if you build `nix-build '<nixpkgs>' -A pkgsCross.mingwW64.threadsCross` you can get the DLL and copy it yourself.
