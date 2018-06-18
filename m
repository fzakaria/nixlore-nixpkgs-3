From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: init at 1.15.3
Date: Mon, 18 Jun 2018 16:59:14 +0000
Message-ID: <41950.c398123723@nixpkgs.nixlore.dev>
In-Reply-To: <41950@nixpkgs.nixlore.dev>
References: <41950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41950#issuecomment-398123723
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already in Nixpkgs (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libedit/default.nix) as libedit. If the upstream src has changed we should reuse that expression (not sure if @troglobit is a better maintainer than @JessThrysoee but I don't want to have both of them in Nixpkgs). Eventually I want to replace it with netbsd.libedit but haven't gotten that far. So if we prefer this version, can we remove libedit as well?
