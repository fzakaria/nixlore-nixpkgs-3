From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ocaml Janestreet Packages: fix installation path of stub dlls.
Date: Tue, 13 Feb 2018 20:08:55 +0000
Message-ID: <34931.c365388400@nixpkgs.nixlore.dev>
In-Reply-To: <34931@nixpkgs.nixlore.dev>
References: <34931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34931#issuecomment-365388400
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

core was not usable in utop, because it failed to load libstubbase.so (from base) and libstubexpect_collect.so (from expect_ppx)
