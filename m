From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: quoted urls for RFC45, only the rebuilds
Date: Thu, 02 Apr 2020 22:41:49 +0000
Message-ID: <84130.c608129078@nixpkgs.nixlore.dev>
In-Reply-To: <84130@nixpkgs.nixlore.dev>
References: <84130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84130#issuecomment-608129078
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `ihaskell` does not look like fixing an URL. `documentation-highlighter` is a rebuild because it copies its dir including `default.nix`. Not sure about the other rebuilds
