From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt: make package names of "full" variants appear as such
Date: Sat, 23 Aug 2014 11:45:35 +0000
Message-ID: <3733.c53150575@nixpkgs.nixlore.dev>
In-Reply-To: <3733@nixpkgs.nixlore.dev>
References: <3733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3733#issuecomment-53150575
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to "nix-env -i qt-full" instead of having the ambiguity of "nix-env -i qt" (or having to use attrnames).
