From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rename mutableUsers to onlyDeclarative
Date: Mon, 25 Jul 2016 09:17:58 +0000
Message-ID: <17210.c234901542@nixpkgs.nixlore.dev>
In-Reply-To: <17210@nixpkgs.nixlore.dev>
References: <17210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17210#issuecomment-234901542
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, the old option name should still work, but give a warning and point to the new name. (Is that what rename.nix does?) As of now, it looks like an incompatible change.
