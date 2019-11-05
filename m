From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: python2 -> python3
Date: Tue, 05 Nov 2019 05:04:54 +0000
Message-ID: <72813.c549664228@nixpkgs.nixlore.dev>
In-Reply-To: <72813@nixpkgs.nixlore.dev>
References: <72813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72813#issuecomment-549664228
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, checked out your branch, ran `nix-shell -I nixpkgs=. --pure -p kicad` same issue
are you saying you cannot reproduce the crash on "create new project" (or "open existing project")?

Additionally, it seems to build and fail identically with `wxGTK31`
