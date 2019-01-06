From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: value is null while a set was expected, at pkgs/top-level/default.nix:63:5 (when nixops deploy)
Date: Sun, 06 Jan 2019 12:33:36 +0000
Message-ID: <51858.c451738168@nixpkgs.nixlore.dev>
In-Reply-To: <51858@nixpkgs.nixlore.dev>
References: <51858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51858#issuecomment-451738168
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, my quickfix applies the bandage at the surface, but I'm not sure if there's a more fundamental issue (maybe `config` shouldn't be null to begin with?).

It would be nice if someone could spare a little time to [git bisect](https://git-scm.com/docs/git-bisect) to see which commit introduced the bug?
