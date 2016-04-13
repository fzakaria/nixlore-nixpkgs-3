From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoogle: add nixos service
Date: Wed, 13 Apr 2016 01:43:54 +0000
Message-ID: <14640.c209184899@nixpkgs.nixlore.dev>
In-Reply-To: <14640@nixpkgs.nixlore.dev>
References: <14640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14640#issuecomment-209184899
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A suggestion for future development is to run the service as an unprivileged user instead of as root. But ofc, being written in Haskell it won't ever have bugs and it will probably only run on localhost anyway. Still, would be nice, I think.
